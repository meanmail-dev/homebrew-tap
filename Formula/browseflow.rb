class Browseflow < Formula
  desc "AI-powered browser automation via MCP"
  homepage "https://meanmail.dev/browseflow"
  url "https://registry.npmjs.org/@meanmail-dev/browseflow/-/browseflow-1.0.5.tgz"
  sha256 "613f0ee5fb588e502416808b7d0577003bcb2085dd10fd6a0c47d1d331f268ac"
  license :cannot_represent

  disable! date: "2026-11-15", because: :discontinued

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]

    # Install extension to share directory
    extension_src = libexec/"lib/node_modules/@meanmail-dev/browseflow/extension"
    (share/"browseflow/extension").install Dir["#{extension_src}/*"]
  end

  def post_install
    ohai "Browseflow installed!"
    ohai ""
    ohai "To complete setup, run:"
    ohai "  browseflow install"
    ohai ""
    ohai "Then load the Chrome extension from:"
    ohai "  #{share}/browseflow/extension"
    ohai ""
    ohai "Configure your MCP client with:"
    ohai "  browseflow"
  end

  def caveats
    <<~EOS
      To complete the installation:

      1. Register the native messaging host:
           browseflow install

      2. Load the Chrome extension:
           Open chrome://extensions/
           Enable "Developer mode"
           Click "Load unpacked" and select:
           #{share}/browseflow/extension

      3. Restart Chrome

      4. Verify installation:
           browseflow doctor

      Configure your MCP client to use: browseflow
    EOS
  end

  test do
    assert_match "Browseflow", shell_output("#{bin}/browseflow help")
  end
end
