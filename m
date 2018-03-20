From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meson: set multiple output dirs in setup hook
Date: Tue, 20 Mar 2018 20:35:07 +0000
Message-ID: <36326.c374747228@nixpkgs.nixlore.dev>
In-Reply-To: <36326@nixpkgs.nixlore.dev>
References: <36326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36326#issuecomment-374747228
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36326&attempt_id=670124cc-749c-4a4d-95f6-073afaf1bdb5)

Attempted: meson

Partial log (click to expand)
```
warning: no directories found matching 'syntax-highlighting'
warning: no files found matching 'authors.txt'
writing manifest file 'meson.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.002s

OK
/nix/store/9vmdws64di028kjjb6zcfmbjcnzynnh7-meson-0.44.0
```
