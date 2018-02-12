From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] buildah: init at 0.11
Date: Mon, 12 Feb 2018 11:19:40 +0000
Message-ID: <34887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34887
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Since we already have `skopeo`, `buildah` might also be a good idea.
Builds the manpages, haven’t yet found out what parts of this thing should be considered the test suite.

A few subcommands might break because of missing runtime dependencies, let’s patch should it happen.

p.p. Containers Workgroup (https://nixos.wiki/wiki/Workgroup:Container)

cc @moretea @nlewo @vdemeester 

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [x] Tested execution of all binary files (usually in `./result/bin/`)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/34887
base-commit: 2bfda206c4246ab815aa63c933fa236c1725a6a2
