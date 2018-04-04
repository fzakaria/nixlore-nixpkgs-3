From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Wed, 04 Apr 2018 13:06:09 +0000
Message-ID: <36785.c378592855@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-378592855
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36785&attempt_id=3a1f8b94-9a7b-4df8-ae86-4f648f04a986)

Attempted: rofi

Partial log (click to expand)
```
- --:--:-- --:--:--
     0

  0     0    0     0    0     0      0      0 --:--:-
- --:--:-- --:--:--     0
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download rofi-unwrapped-1.5.1.tar.gz from any mirror
builder for ‘/nix/store/ixlc30aixlyshc75x52i0q9cnvs24gmq-rofi-unwrapped-1.5.1.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/qmpa38911ld7jhas5w3ai0rfvn86ix9j-rofi-unwrapped-1.5.1.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/p8sc720ka47hcwb8w6x2afd79s0103wg-rofi-1.5.1.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/p8sc720ka47hcwb8w6x2afd79s0103wg-rofi-1.5.1.drv’ failed
```
