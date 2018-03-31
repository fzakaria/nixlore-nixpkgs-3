From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] go_1_10: 1.10 -> 1.10.1, g_1_9: 1.9.4 -> 1.9.5
Date: Sat, 31 Mar 2018 16:03:11 +0000
Message-ID: <38233.c377703316@nixpkgs.nixlore.dev>
In-Reply-To: <38233@nixpkgs.nixlore.dev>
References: <38233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38233#issuecomment-377703316
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38233&attempt_id=835643f6-2811-46c4-adc6-27878281bd2e)

Attempted: gopass, docker, prometheus

Partial log (click to expand)
```
shrinking /nix/store/qq68fzbkfb0whq738py2hjib7qvvymq8-docker-18.03.0-ce/libexec/docker/dockerd
patching script interpreter paths in /nix/store/qq68fzbkfb0whq738py2hjib7qvvymq8-docker-18.03.0-ce
checking for references to /build in /nix/store/qq68fzbkfb0whq738py2hjib7qvvymq8-docker-18.03.0-ce...
shrinking RPATHs of ELF executables and libraries in /nix/store/n5v5hm0yn1gswqnhm73nsy2rf25iif7d-docker-18.03.0-ce-man
gzipping man pages under /nix/store/n5v5hm0yn1gswqnhm73nsy2rf25iif7d-docker-18.03.0-ce-man/share/man/
patching script interpreter paths in /nix/store/n5v5hm0yn1gswqnhm73nsy2rf25iif7d-docker-18.03.0-ce-man
checking for references to /build in /nix/store/n5v5hm0yn1gswqnhm73nsy2rf25iif7d-docker-18.03.0-ce-man...
/nix/store/whjpf09mxzwv69xralhczgh1vbpxg7ws-gopass-1.6.11-bin
/nix/store/qq68fzbkfb0whq738py2hjib7qvvymq8-docker-18.03.0-ce
/nix/store/q3m8rw4pdninx5wp0g703hr8xc2y0rdz-prometheus-1.8.1-bin
```
