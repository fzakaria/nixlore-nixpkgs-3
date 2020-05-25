From: "Kiwi" <Kiwi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] mlv-app: init at 1.11
Date: Mon, 25 May 2020 16:59:27 +0000
Message-ID: <88882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88882
X-GitHub-Login: Kiwi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
I recently bought a Canon 7D DSLR and with the help of https://www.magiclantern.fm/ it can shoot RAW video in the (magic lantern) MLV format. To actually use the MLV files requires post processing. [MLV App](https://mlv.app) is quite popular for this. We didn't have it so I packaged it.
```What is MLV App? Lightroom, but for Magic Lantern MLV Video (and open source and cross platform)```
###### Things done
Added mlv-app. I haven't done too much testing yet since I just got the camera and haven't done a lot with it yet but so far so good. If I get an installation of macOS working again I'll try and  add the macOS version... since I need to do that for a few other packages I maintain anyway.

- [x] Tested using sandboxing ([nix.useSandbox](https://nixos.org/nixos/manual/options.html#opt-nix.useSandbox) on NixOS, or option `sandbox` in [`nix.conf`](https://nixos.org/nix/manual/#sec-conf-file) on non-NixOS linux)
- Built on platform(s)
   - [x] NixOS
   - [ ] macOS
   - [ ] other Linux distributions
- [ ] Tested via one or more NixOS test(s) if existing and applicable for the change (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
- [ ] Tested compilation of all pkgs that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review wip"`
- [x] Tested execution of all binary files (usually in `./result/bin/`)
- [ ] Determined the impact on package closure size (by running `nix path-info -S` before and after)
- [ ] Ensured that relevant documentation is up to date
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/.github/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/88882
base-commit: cedace7fc1a97d6fffaf20be3d004cd00e82f45e
