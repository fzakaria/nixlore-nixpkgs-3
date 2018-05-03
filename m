From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iconpack-obsidian: init at 4.0.1
Date: Thu, 03 May 2018 19:35:32 +0000
Message-ID: <39941.c386411422@nixpkgs.nixlore.dev>
In-Reply-To: <39941@nixpkgs.nixlore.dev>
References: <39941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39941#issuecomment-386411422
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39941&attempt_id=a6ce53da-20c3-4b23-b9d1-fc58d1cce3e5)

Attempted: iconpack-obsidian

Partial log (click to expand)
```

trying https://github.com/madmaxms/iconpack-obsidian/archive/v4.0.1.tar.gz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   134    0   134    0     0     51      0 --:--:--  0:00:02 --:--:--    51
100 67.3M    0 67.3M    0     0   867k      0 --:--:--  0:01:19 --:--:--  883k
unpacking source archive /private/tmp/nix-build-source.drv-0/v4.0.1.tar.gz
fixed-output derivation produced path '/nix/store/8k4n1vmhkdfi4wj51n42lymjikzn1yzb-source' with sha256 hash '1kpp81rszyzpja3wpdijgkkkahq2czdyihmf4f3915m941dynqpi' instead of the expected hash '1mlaldqjc3am2d2m577fhsidlnfqlhmnf1l8hh50iqr94mc14fab'
cannot build derivation '/nix/store/m1aicj9g85z38j6fksrmdfln2fr5qyy8-iconpack-obsidian-4.0.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/m1aicj9g85z38j6fksrmdfln2fr5qyy8-iconpack-obsidian-4.0.1.drv' failed
```
