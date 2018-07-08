From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] baresip: 0.5.9 -> 0.5.10
Date: Sun, 08 Jul 2018 10:33:38 +0000
Message-ID: <43211.c403278281@nixpkgs.nixlore.dev>
In-Reply-To: <43211@nixpkgs.nixlore.dev>
References: <43211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43211#issuecomment-403278281
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43211&attempt_id=7659455c-458a-406c-921e-707507dccfb3)

Attempted: baresip

Partial log (click to expand)
```
shrinking /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib/baresip/modules/sndfile.so
shrinking /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib/baresip/modules/l16.so
shrinking /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib/baresip/modules/selfview.so
shrinking /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib/baresip/modules/sdl.so
shrinking /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib/baresip/modules/portaudio.so
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/lib  /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10/bin 
patching script interpreter paths in /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10
checking for references to /tmp/nix-build-baresip-0.5.10.drv-0 in /nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10...
/nix/store/fsslqnfv95hwc65kl69g9mx62qcs82bn-baresip-0.5.10
```
