From: "casey" <casey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] alacritty: unstable 2017-09-02 -> 2017-10-17
Date: Thu, 19 Oct 2017 03:07:31 +0000
Message-ID: <30560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30560
X-GitHub-Login: casey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update to alacritty. Now includes live font resizing:

https://github.com/jwilm/alacritty/commit/8a0b1d9c3f5a9ddb98469a340bbcd06374d4a24e

The commit that I updated to was a few later, which also includes some bug fixes:

https://github.com/jwilm/alacritty/commit/5ac42bb13bc68c5cbc44869dc9fc9ac19402a6e6

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions

Tests pass and terminal works.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30560
base-commit: 27b7192726e565b463fd5af74842a6d0287fec48
