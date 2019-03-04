From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Zero Hydra Failures: 19.03 edition
Date: Mon, 04 Mar 2019 15:07:14 +0000
Message-ID: <56826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56826
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all! Sorry for the delay, but here goes:

# ![image](https://user-images.githubusercontent.com/341954/53741663-2dbf3400-3e97-11e9-9f98-fc9ebd2e196b.png) Zero Hydra Failures  ![image](https://user-images.githubusercontent.com/341954/53741696-3adc2300-3e97-11e9-9a46-09c8567b1f90.png)

As of [today](https://hydra.nixos.org/eval/1507781), we have 630 failing jobs. For more up-to-date information, check [here](https://hydra.nixos.org/jobset/nixos/release-19.03)!

The deal is [as before](https://github.com/NixOS/nixpkgs/issues/45960), we want to get this number as close to 0 as possible before the release! If you want to help, which would be much appreciated:

1. Pick a failing package
2. Work out why it's failing and fix it
3. Create a PR containing the fix against the `master` branch (or `staging` if it causes a mass rebuild) and mention this issue in your description. If it gets missed out, make sure to cc @NixOS/backports to get it backported (or make a backport PR yourself, in which you also cc the backports team).

[Image originally by Donald Scott, CC-BY-SA 4.0](https://commons.wikimedia.org/wiki/File:Koi_in_pond.jpg)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56826
