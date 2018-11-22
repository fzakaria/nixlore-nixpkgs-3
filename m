From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Go cross compilation
Date: Thu, 22 Nov 2018 18:25:34 +0000
Message-ID: <50835.c441099923@nixpkgs.nixlore.dev>
In-Reply-To: <50835@nixpkgs.nixlore.dev>
References: <50835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50835#issuecomment-441099923
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Timed out, unknown build status on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50835&attempt_id=05db44fa-02c7-4cb8-89d6-a6362953ab76)

Attempted: direnv

Partial log (click to expand)
```
cannot build derivation '/nix/store/6pddh23sr6k113jqjiiv6b3r5z0bqa4n-Librpcsvc-osx-10.11.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/a27qcfhv8lii0vyq4gs53jhcykl8cg1p-top-osx-10.11.6.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/1ydm8g4jx9i5kaxldq9g2hswzjzs9jfx-system_cmds-osx-10.11.6.drv': 7 dependencies couldn't be built
cannot build derivation '/nix/store/s5hrwbw20gbl90zm4pkakyhf08ppb731-top-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kl1bcqk9snzyyx4bn4x2ymv6zy5c5cz6-sysctl-1003.1-2008.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/ri1bcacbpcn2i8zfbchrls6xgwi233sb-procps-1003.1-2008.drv': 6 dependencies couldn't be built
cannot build derivation '/nix/store/74xnm7kn0zr5kbz2a3xrqwn4y2x3f20i-go-1.11.2.drv': 10 dependencies couldn't be built
cannot build derivation '/nix/store/5gh6y8l6xgcfg18nsbmjy3y4qn3aq2ya-govers-20150109-3b5f175.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/bkkvcbria8vca7pwdajsscmnhr0c2bi8-direnv-2.17.0.drv': 4 dependencies couldn't be built
error: build of '/nix/store/bkkvcbria8vca7pwdajsscmnhr0c2bi8-direnv-2.17.0.drv' failed
```
