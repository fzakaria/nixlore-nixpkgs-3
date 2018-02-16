From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Fri, 16 Feb 2018 22:13:08 +0000
Message-ID: <33975.c366373663@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-366373663
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33975&attempt_id=dde6bcbb-34ae-4e21-915d-b5e4d04517cd)

Partial log (click to expand)
```
    = note: the method `hash` exists but the following trait bounds were not satisfied:
            `*const str : std::hash::Hash`

error: aborting due to 5 previous errors

error: Could not compile `pest`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for ‘/nix/store/xgbamvfp85z8gcc5xgrh9m08cwa13ngg-gutenberg-0.3.0.drv’ failed with exit code 101
error: build of ‘/nix/store/xgbamvfp85z8gcc5xgrh9m08cwa13ngg-gutenberg-0.3.0.drv’ failed
```
