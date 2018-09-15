From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] youtube-dl: 2018.08.04 -> 2018.09.10
Date: Sat, 15 Sep 2018 17:34:34 +0000
Message-ID: <46708.c421604581@nixpkgs.nixlore.dev>
In-Reply-To: <46708@nixpkgs.nixlore.dev>
References: <46708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46708#issuecomment-421604581
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46708&attempt_id=2a8ffc0a-6f7a-4d18-bd8d-d5d0e36d6629)

Attempted: youtube-dl

Partial log (click to expand)
```
Successfully installed youtube-dl-2018.9.10
/build/youtube-dl
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10
gzipping man pages under /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10/lib  /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10/bin
patching script interpreter paths in /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10
checking for references to /build in /nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10...
wrapping `/nix/store/awgmm6rmm1ksvm9icix15i8iaj0dmckr-python3.6-youtube-dl-2018.09.10/bin/youtube-dl'...
```
