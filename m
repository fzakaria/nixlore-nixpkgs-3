From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] connman: 1.35 -> 1.36
Date: Sat, 19 May 2018 15:22:19 +0000
Message-ID: <40775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40775
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ver 1.36:
	Fix issue with DNS short response on error handling.
	Fix issue with handling incoming DNS requests.
	Fix issue with handling empty timeserver list.
	Fix issue with incorrect DHCP byte order.
	Fix issue with AllowDomainnameUpdates handling.
	Fix issue with IPv4 link-local IP conflict error.
	Fix issue with handling WISPr over TLS connections.
	Fix issue with WiFi background scanning handling.
	Fix issue with WiFi disconnect+connect race condition.
	Fix issue with WiFi scanning and tethering operation.
	Fix issue with WiFi security change handling.
	Fix issue with missing signal for WPS changes.
	Fix issue with online check retry handling.
	Add support for systemd-resolved backend.
	Add support for mDNS configuration setup.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `build-use-sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40775
base-commit: 28c1c0ab26b2b18f838b5275146210938b0b1643
