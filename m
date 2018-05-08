From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] poppler: 0.63.0 -> 0.64.0
Date: Tue, 08 May 2018 18:08:36 +0000
Message-ID: <39742.c387491946@nixpkgs.nixlore.dev>
In-Reply-To: <39742@nixpkgs.nixlore.dev>
References: <39742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39742#issuecomment-387491946
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39742&attempt_id=679b22ca-dad6-4e38-97b2-6f1f09c6709b)

Attempted: texlive.bin.core

Partial log (click to expand)
```
cannot build derivation '/nix/store/4ncmv0al9s7ry3j74r9qbqvqy58arw9y-apple-framework-CoreText.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/dqby29d4rbqh26lp1bw544s3nvgybb4i-apple-framework-ImageIO.drv': 5 dependencies couldn't be built
cannot build derivation '/nix/store/vfwia15ywl2zjdqy5xjpm6malp1mqpny-apple-framework-ApplicationServices.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/ac91mm7pks9i88v2j6ima3a6ac0jnj2w-libuv-1.20.2.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/jjjqdd06vjpdc6bcy8n0f6samz9h0vz8-cmake-3.10.2.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/haq14rjhn27lvd3fhm70rnwm5s3cynrp-openjpeg-2.3.0.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/l640r8p88bgxqy27wb96scmhgnkhz9kd-poppler-data-0.4.9.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/rj3ing7gyy47cnf4cg8kqhpc6a97wxyi-poppler-min-0.64.0.drv': 13 dependencies couldn't be built
cannot build derivation '/nix/store/ayqfk7mspi1a78idyz81w95jdz7163bv-texlive-bin-2017.drv': 15 dependencies couldn't be built
error: build of '/nix/store/ayqfk7mspi1a78idyz81w95jdz7163bv-texlive-bin-2017.drv' failed
```
