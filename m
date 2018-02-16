From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gutenberg: init at 0.3.1
Date: Fri, 16 Feb 2018 22:19:53 +0000
Message-ID: <33975.c366375079@nixpkgs.nixlore.dev>
In-Reply-To: <33975@nixpkgs.nixlore.dev>
References: <33975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33975#issuecomment-366375079
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.33975&attempt_id=451c6439-9332-4831-b2f4-3d3a704a1bb3)

Partial log (click to expand)
```
    = note: the method `hash` exists but the following trait bounds were not satisfied:
            `*const str : std::hash::Hash`

error: aborting due to 5 previous errors

error: Could not compile `pest`.
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/vz35pik6lzhqs10dc95r288v83n5km5l-gutenberg-0.3.0.drv' failed with exit code 101
error: build of '/nix/store/vz35pik6lzhqs10dc95r288v83n5km5l-gutenberg-0.3.0.drv' failed
```
