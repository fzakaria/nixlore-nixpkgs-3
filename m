From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deluge: use mkEnableOption, add test
Date: Fri, 13 Apr 2018 08:46:42 +0000
Message-ID: <33679.c381068588@nixpkgs.nixlore.dev>
In-Reply-To: <33679@nixpkgs.nixlore.dev>
References: <33679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33679#issuecomment-381068588
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33679&attempt_id=f96c89cc-6c08-4364-9113-3677fba43134)

Attempted: deluge

Partial log (click to expand)
```
warning: no previously-included files found matching 'deluge/ui/web/js/*-debug.js'
no previously-included directories found matching 'deluge/ui/web/docs'
no previously-included directories found matching 'deluge/scripts'
writing manifest file 'deluge.egg-info/SOURCES.txt'
running build_ext

----------------------------------------------------------------------
Ran 0 tests in 0.000s

OK
```
