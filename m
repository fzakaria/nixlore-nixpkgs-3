From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxconsoletools: rename from linuxConsoleTools, enable strictDeps & structuredAttrs
Date: Thu, 17 Dec 2026 03:29:29 +0000
Message-ID: <496300.c7794015401@nixpkgs.nixlore.dev>
In-Reply-To: <496300@nixpkgs.nixlore.dev>
References: <496300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496300#issuecomment-7794015401
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  ## :white_check_mark: `nixpkgs-review` result

  Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

  Command: `nixpkgs-review pr 496300`
  Commit: [`68d34925cfbb1c41619ec2599bbf5521891ce15b`](https://github.com/NixOS/nixpkgs/commit/68d34925cfbb1c41619ec2599bbf5521891ce15b) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/68d34925cfbb1c41619ec2599bbf5521891ce15b..pull/496300/head))
  Merge: [`f2ec1ed231e0d6321a3d3eb00de7364aac21a47d`](https://github.com/NixOS/nixpkgs/commit/f2ec1ed231e0d6321a3d3eb00de7364aac21a47d)

  Logs: https://github.com/quantenzitrone/nixpkgs-review-gha/actions/runs/49966461598/attempts/1
  Download packages from cache:

- `x86_64-linux````shell
  nix-store -r \
    --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
    --option trusted-public-keys '
      cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
      nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
    ' \
    /nix/store/bkwjcbmga24w8j07py6zg0x79vwagw6z-hid-fanatecff-0.2.3 \
    /nix/store/ml3bizqwwy455qxwchmkq410grn0bdas-hid-fanatecff-0.2.3 \
    /nix/store/kr694b41d1hhr6c4ffj4795zpb26xfp6-linuxconsoletools-1.8.1 \
    /nix/store/k882jx9n1gfm9hwv1q2aq7niaarq9lcd-hid-fanatecff-0.2.3 \
    /nix/store/g5n1bz8grg5gwgx86rw795n37ifdwyvn-hid-fanatecff-0.2.3 \
    /nix/store/pqs6q16633libkyxmvbvvgvyzxbxbmf3-hid-fanatecff-0.2.3 \
    /nix/store/qhpj9gmsr2hk9i888sszlk21hk1rzd5y-hid-fanatecff-0.2.3 \
    /nix/store/vd6cin7f53jshj6y7mgia0k595yvdr7r-oversteer-0.8.3 \
    /nix/store/zaq8l17i0kwa351852awvl80l0x1hkaj-hid-fanatecff-0.2.3 \
    /nix/store/5ixg00np6jmrcap5mcsyv0s3p2j93mim-hid-fanatecff-0.2.3
  ```
- `aarch64-linux````shell
  nix-store -r \
    --option binary-caches 'https://cache.nixos.org/ https://attic.quantenzitrone.eu/nixpkgs-review-gha' \
    --option trusted-public-keys '
      cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=
      nixpkgs-review-gha:jvcnB3JqNATfD5mtYP9Sq5xhhOYcfLsfCJ76TxevLSY=
    ' \
    /nix/store/nyrynpq8g6gy6d3g98bijb92ahc44vcw-hid-fanatecff-0.2.3 \
    /nix/store/c61qh0789xklp7d67lmpbdkpjahz5kfj-hid-fanatecff-0.2.3 \
    /nix/store/vdk3b4gagldxai0a6dbq3746vkz6l5h7-hid-fanatecff-0.2.3 \
    /nix/store/wyz8vqbki5asyw4p8glyxxy4s7ybfzqj-oversteer-0.8.3 \
    /nix/store/slgjxpb2fyagdsi70kx38rapp39r36mb-linuxconsoletools-1.8.1 \
    /nix/store/s21pijjbi6mkvadhch6crg6ijqiwic6c-hid-fanatecff-0.2.3 \
    /nix/store/a9pw3mfgkh9fspfr2rb5gjdjp6wrwwxd-hid-fanatecff-0.2.3
  ```
  ---

  ### `x86_64-linux`

    :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- linuxConsoleTools

    :white_check_mark: 10 packages built:

- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxKernel.packages.linux_6_1.hid-fanatecff
- linuxKernel.packages.linux_6_12.hid-fanatecff
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_7_3.hid-fanatecff)
- linuxPackages_xanmod_latest.hid-fanatecff (linuxKernel.packages.linux_xanmod_latest.hid-fanatecff, linuxPackages_xanmod_stable.hid-fanatecff)
- linuxPackages_xanmod.hid-fanatecff (linuxKernel.packages.linux_xanmod.hid-fanatecff)
- linuxPackages_zen.hid-fanatecff (linuxKernel.packages.linux_zen.hid-fanatecff)
- linuxconsoletools
- oversteer

  ---

  ### `aarch64-linux`

    :fast_forward: 1 package present in ofBorgs evaluation, but not found in the checkout:

- linuxConsoleTools

    :white_check_mark: 7 packages built:

- linuxKernel.packages.linux_6_12.hid-fanatecff
- linuxPackages.hid-fanatecff (linuxKernel.packages.linux_6_18.hid-fanatecff)
- linuxKernel.packages.linux_6_6.hid-fanatecff
- linuxPackages_latest.hid-fanatecff (linuxKernel.packages.linux_7_3.hid-fanatecff)
- linuxconsoletools
- linuxKernel.packages.linux_6_1.hid-fanatecff
- oversteer
