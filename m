From: "richardipsum" <richardipsum@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] luxio: init at 13
Date: Sun, 24 Sep 2017 14:38:59 +0000
Message-ID: <29742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29742
X-GitHub-Login: richardipsum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Hi!

I would like to package a git network auth package known as [Gitano](https://wiki.gitano.org.uk/)
Luxio is a dependency of Gitano's, it is a set of lua bindings to POSIX functionality.

I'll be opening separate PRs for each Gitano dependency, since that should make it easier to review.

###### Things done

- [ ] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [] NixOS
   - [ ] macOS
   - [X] Linux

I have tested all Gitano dependencies by building and testing Gitano itself using Nix on GNU/Linux.
I'm also happy to maintain Gitano and all its dependencies for the foreseeable future.

Thanks!
Richard

---
GitHub: https://github.com/NixOS/nixpkgs/pull/29742
base-commit: 412fa16bffcb915f796e95b12281bc568be7c1ae
