From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hplip: 3.17.11 -> 3.18.3
Date: Sat, 28 Apr 2018 08:43:15 +0000
Message-ID: <39625.c385153673@nixpkgs.nixlore.dev>
In-Reply-To: <39625@nixpkgs.nixlore.dev>
References: <39625@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39625#issuecomment-385153673
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39625&attempt_id=4063555e-de3e-4386-8d0e-84c65948c082)

Attempted: hplip

The following builds were skipped because they don't evaluate on x86_64-linux: hplipWithPlugin_3_16_11, hplipWithPlugin

Partial log (click to expand)
```

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnfree = true; }
to ~/.config/nixpkgs/config.nix.


these derivations will be built:
  /nix/store/vlsjpx9av5r6jdcw3jajhak4firjx81f-hplip-3.18.4.drv
waiting for locks or build slots...
/nix/store/g9dwjiq8zxbyzn7qn51y2l59hfs03ccm-hplip-3.18.4
```
