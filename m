From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rubiks: fix build
Date: Fri, 27 Apr 2018 20:01:09 +0000
Message-ID: <39608.c385078842@nixpkgs.nixlore.dev>
In-Reply-To: <39608@nixpkgs.nixlore.dev>
References: <39608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39608#issuecomment-385078842
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.39608&attempt_id=ef99fa2a-b799-4949-aa99-857649cafc58)

Attempted: rubiks

Partial log (click to expand)
```
shrinking /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin/cubex
shrinking /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin/mcube
shrinking /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin/cu2
shrinking /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin/dikcube
shrinking /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin/size222
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912/bin
patching script interpreter paths in /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912
checking for references to /build in /nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912...
/nix/store/x3vmsax3pyl151v857iqsnhpnrjwdv5v-rubiks-20070912
```
