From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.av: 0.4.1 -> 0.5.3
Date: Fri, 12 Oct 2018 07:57:46 +0000
Message-ID: <48079.c429239311@nixpkgs.nixlore.dev>
In-Reply-To: <48079@nixpkgs.nixlore.dev>
References: <48079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48079#issuecomment-429239311
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.48079&attempt_id=9d56e0fe-bbe2-4e3d-a27d-234f67ef3b27)

Attempted: pythonPackages.av

Partial log (click to expand)
```
shrinking /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/lib/python2.7/site-packages/av/container/output.so
shrinking /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/lib/python2.7/site-packages/av/container/streams.so
shrinking /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/lib/python2.7/site-packages/av/container/core.so
shrinking /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/lib/python2.7/site-packages/av/container/pyio.so
strip is /nix/store/dxf1m7dhc4qb655bdljc1fsd74v1nag3-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/lib  /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/bin
patching script interpreter paths in /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3
checking for references to /build in /nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3...
wrapping `/nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3/bin/pyav'...
/nix/store/7fn4ic1js5s6lq3fw363bhk6xfvd8d9k-python2.7-av-0.5.3
```
