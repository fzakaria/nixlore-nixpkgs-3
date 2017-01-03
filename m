From: "jgertm" <jgertm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] bitbucket-server-cli: init at 0.7.0
Date: Tue, 03 Jan 2017 14:06:55 +0000
Message-ID: <21616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21616
X-GitHub-Login: jgertm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This commit introduces the ```stash``` command which allows users to interact Atlassian's enterprise BitBucket (BitBucket Server/ formerly Atlassian Stash).

###### Things done

- [ ] Tested using sandboxing
  ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS,
    or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file)
    on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] Linux
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/21616
base-commit: c6ec873aec15513e19c85b496be3f14bebd99303
