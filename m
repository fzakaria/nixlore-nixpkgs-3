From: "Mistyttm" <Mistyttm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] teams/obs: init
Date: Sun, 13 Dec 2026 08:19:31 +0000
Message-ID: <601740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601740
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261213081931.xSA27Zb4q8UORoRpKh4WURkuRQdNckRVo_DGwFYkioQ@z>

Whilst helping with the Gaming team's general updates, we found that OBS has been severely lacking in maintenance. I've spent the last few weeks updating it to fit with nixpkgs. But now comes the part that is very helpful. I was originally going to put OBS under the gaming team, but I've decided the better approach will be to have a dedicated OBS team. Just allows us to properly maintain OBS and its plugins (and avoid pinging all the gaming maintainers ^-^)

We're starting the team with @iedame, @moeleak, and myself

I will also ping the old maintainers, I haven't added you because I haven't had a chance to discuss this with any of you so I'd rather it not come as a shock/surprise (@fpletz, @jb55, and @materusPL will need to be added to the maintainer list if they still want to help out, also pinging @flexiondotorg who was the maintainer of most of the older plugins)

Feel free to let me know if you want to help out with keeping OBS up to date, I should be able to invite you to the Gaming team matrix room which is where we can have discussion ^^)

~~This is going to be a draft until the main team gets approved and everything syncs up :)~~

## Things done

- [X] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [X] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/601740
base-commit: 619da856dd394883fb606cb69d6ef89a9f50d50e
