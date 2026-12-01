class LibruisRenderVulkan < Formula
  desc "Vulkan renderer for ruis GUI library."
  homepage "https://github.com/cppfw/ruis-render-vulkan"
  url "https://github.com/cppfw/ruis-render-vulkan/archive/0.0.4.tar.gz"
  sha256 "c39eb743acffe16014b0a843283797c9b7ea1e96d8826668e88746e8706aea43"

  depends_on "prorab" => :build
  depends_on "prorab-extra" => :build
  depends_on "libruis"
  depends_on "molten-vk"
  depends_on "libr4"

  # use gmake here because otherwise homebrew uses default Mac's make which is of too old version 3.81
  def install
    ENV['PATH'] += ":#{ENV['HOMEBREW_PREFIX']}/bin"
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "install", "PREFIX=#{prefix}", "lint=off"
  end

  test do
    system "#{ENV['HOMEBREW_PREFIX']}/opt/make/libexec/gnubin/make", "--include-dir=#{ENV['HOMEBREW_PREFIX']}/include", "test"
  end
end
