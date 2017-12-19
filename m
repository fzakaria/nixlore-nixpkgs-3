From: "nickbeljaev" <nickbeljaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: solvespace release-17.09
Date: Tue, 19 Dec 2017 17:54:22 +0000
Message-ID: <32819.c352836261@nixpkgs.nixlore.dev>
In-Reply-To: <32819@nixpkgs.nixlore.dev>
References: <32819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32819#issuecomment-352836261
X-GitHub-Login: nickbeljaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar Not having good ideas I'm install new release-17.09 (from file https://d3g5gsiof5omrk.cloudfront.net/nixos/17.09/nixos-17.09.2378.af7e47921c4/nixos-minimal-17.09.2378.af7e47921c4-x86_64-linux.iso) in vbox, with solvespace in system configuration.nix. 
When load solvespace it work correct but it version was 2.1 (see screenshot), then check version nixos and it was 17.03 (see screenshot) but in configuration.nix set 17.09 (see screenshot). We see that using setup file 17.09 with 17.09 in configuration realy set 17.03. Please, check real version nixos in Your qemu, this important for my next steps. And version solvespace (Help -> About), it must be 3.0 in 17.09.
![selection_003](https://user-images.githubusercontent.com/32425481/34171107-3f2cbc4c-e4fe-11e7-974e-705938bbf3e1.png)
![selection_004](https://user-images.githubusercontent.com/32425481/34171142-5e3ed110-e4fe-11e7-90f7-873d36f002a5.png)
![selection_005](https://user-images.githubusercontent.com/32425481/34171150-6872b0f2-e4fe-11e7-904e-a6b0c73d11b5.png)
