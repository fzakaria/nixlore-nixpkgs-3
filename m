From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] treewide: Remove some crossAttrs
Date: Wed, 25 Jul 2018 01:29:09 +0000
Message-ID: <44065.c407603322@nixpkgs.nixlore.dev>
In-Reply-To: <44065@nixpkgs.nixlore.dev>
References: <44065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44065#issuecomment-407603322
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44065&attempt_id=c2b58db0-9116-4529-9119-6bf467f3d783)

Attempted: nlohmann_json, prboom

Partial log (click to expand)
```
checking for snprintf... yes
checking for vsnprintf... yes
checking for mmap... yes
checking for usleep... yes
checking for sched_setaffinity... no
checking for pow in -lm... yes
checking for OpenGL support... yes
checking for sdl-config... /nix/store/6wyj5sfs8pm5iq7yx9mnza1w0z5h552h-SDL-1.2.15-dev/bin/sdl-config
building of '/nix/store/nyczly0bjykm5s4a3lvffvk1dfcqp53q-prboom-2.5.0.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/nyczly0bjykm5s4a3lvffvk1dfcqp53q-prboom-2.5.0.drv' failed
```
