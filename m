From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: disable default CA bundle
Date: Sat, 23 Jun 2018 10:34:34 +0000
Message-ID: <42415.c399663627@nixpkgs.nixlore.dev>
In-Reply-To: <42415@nixpkgs.nixlore.dev>
References: <42415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42415#issuecomment-399663627
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42415&attempt_id=d46c5499-4309-4cda-9fc0-2fdda2a3c3ba)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/w5cbwngadjv4l06z42r569jqmqw0bjin-curl-7.60.0-man
checking for references to /build in /nix/store/w5cbwngadjv4l06z42r569jqmqw0bjin-curl-7.60.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/3515syg5aidgl1krph715lqa7nl7qyaw-curl-7.60.0-devdoc
gzipping man pages under /nix/store/3515syg5aidgl1krph715lqa7nl7qyaw-curl-7.60.0-devdoc/share/man/
patching script interpreter paths in /nix/store/3515syg5aidgl1krph715lqa7nl7qyaw-curl-7.60.0-devdoc
checking for references to /build in /nix/store/3515syg5aidgl1krph715lqa7nl7qyaw-curl-7.60.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/2bl4kq3h5b4ivdas762jdyk5vvmairdn-curl-7.60.0-debug
patching script interpreter paths in /nix/store/2bl4kq3h5b4ivdas762jdyk5vvmairdn-curl-7.60.0-debug
checking for references to /build in /nix/store/2bl4kq3h5b4ivdas762jdyk5vvmairdn-curl-7.60.0-debug...
/nix/store/9vbr9jzwm8953p3qj8jxc2cvhyn48cab-curl-7.60.0-bin
```
