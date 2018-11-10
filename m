From: "dywedir" <dywedir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] iwd: 0.9 -> 0.11
Date: Sat, 10 Nov 2018 17:11:22 +0000
Message-ID: <50195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50195
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ver 0.11:
> 	Fix issue with handling EAP-TTLS and redundant L flags.
> 	Fix issue with handling EAP-TLS upper limit on request size.
>	Fix issue with handling handshake complete after setting keys.
>	Fix issue with handling access points with too many rates.
>	Fix issue with requiring PSK if passphrase is present.
>	Add support for retrieving list of hidden access points.
>	Add support for tunneled MS-CHAP.
>
> ver 0.10:
>	Fix issue with Ethernet authentication packet handling.
>	Fix issue with ad-hoc network scan results in station mode.
>	Fix issue with cancellation of ongoing rekey offload.
>	Add support for setting per-mac GTK credentials.
>	Add support for using external Embedded Linux library.

###### Things done

- [x] Tested using sandboxing ([nix.useSandbox](http://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](http://nixos.org/nix/manual/#sec-conf-file) on non-NixOS)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nox --run "nox-review wip"`
- [ ] Tested execution of all binary files (usually in `./result/bin/`)
- [x] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/50195
base-commit: c70dc32d726dd5da1a2907633ef393c80f046b47
