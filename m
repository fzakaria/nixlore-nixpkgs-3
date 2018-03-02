From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update VapourSynth
Date: Fri, 02 Mar 2018 21:12:27 +0000
Message-ID: <35882.c370053774@nixpkgs.nixlore.dev>
In-Reply-To: <35882@nixpkgs.nixlore.dev>
References: <35882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35882#issuecomment-370053774
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.35882&attempt_id=5411cea0-d58b-47dc-b12d-2f257142b190)

Partial log (click to expand)
```
shrinking /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib/vapoursynth/libremovegrain.so
shrinking /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib/vapoursynth/libmorpho.so
shrinking /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib/vapoursynth/libmiscfilters.so
shrinking /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib/libvapoursynth-script.so.0.0.0
shrinking /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib/python3.6/site-packages/vapoursynth.so
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/lib  /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43/bin 
patching script interpreter paths in /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43
checking for references to /tmp/nix-build-vapoursynth-R43.drv-0 in /nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43...
/nix/store/9r857nl3bq1zfr4hbqlriik5s98vb03g-vapoursynth-R43
```
