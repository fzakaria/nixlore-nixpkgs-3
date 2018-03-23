From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] osrm-backend: 5.15.0 -> 5.16.3
Date: Fri, 23 Mar 2018 20:29:55 +0000
Message-ID: <37072.c375789405@nixpkgs.nixlore.dev>
In-Reply-To: <37072@nixpkgs.nixlore.dev>
References: <37072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37072#issuecomment-375789405
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37072&attempt_id=268c7c41-0750-40f0-94e8-77fc7202ce07)

Attempted: osrm-backend

Partial log (click to expand)
```
shrinking /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin/osrm-contract
shrinking /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin/osrm-extract
shrinking /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin/osrm-customize
shrinking /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin/osrm-partition
shrinking /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin/osrm-routed
strip is /nix/store/fzcs0fn6bb04m82frhlb78nc03ny3w55-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/lib  /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3/bin
patching script interpreter paths in /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3
checking for references to /build in /nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3...
/nix/store/b45fal7hkanxxlmn81hbbw3ldln91whm-osrm-backend-5.16.3
```
