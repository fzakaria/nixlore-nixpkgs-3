From: "Davorak" <Davorak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can not install nixos.pkgs.rake
Date: Mon, 02 Sep 2013 20:04:07 +0000
Message-ID: <903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/903
X-GitHub-Login: Davorak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was right after and update and rebuild on nixos, running on vmware fusion 4.1.4.

My goal was to install vagrant and if possible make a package for it.

Error:

 nix-env -iA nixos.pkgs.rake
installing `rake-0.8.1'
these derivations will be built:
  /nix/store/20pmaxb77c7x5l34h84qmpzcxr5507ix-rake-0.8.1.drv
building path(s)`/nix/store/7hsaslrh92k3ss351zibxjl25lx308af-rake-0.8.1'
building /nix/store/7hsaslrh92k3ss351zibxjl25lx308af-rake-0.8.1
unpacking sources
unpacking source archive /nix/store/wcw3r8sqcj64a43d3xv6xs8xcsnla81a-rake-0.8.1.tgz
source root is rake-0.8.1
patching sources
configuring
no configure script, doing nothing
building
installing
/nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in `require': cannot load such file -- ftools (LoadError)
        from /nix/store/m1mgqmkx23hyqr8sp1533x4mhcv6fpqf-ruby-1.9.3-p429/lib/ruby/1.9.1/rubygems/custom_require.rb:36:in`require'
        from install.rb:3:in `<main>'
builder for`/nix/store/20pmaxb77c7x5l34h84qmpzcxr5507ix-rake-0.8.1.drv' failed with exit code 1
error: build of `/nix/store/20pmaxb77c7x5l34h84qmpzcxr5507ix-rake-0.8.1.drv' failed

---
GitHub: https://github.com/NixOS/nixpkgs/issues/903
