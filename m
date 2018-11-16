From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [18.09] curl: 7.61.0 -> 7.62.0
Date: Fri, 16 Nov 2018 23:04:21 +0000
Message-ID: <50479.c439555599@nixpkgs.nixlore.dev>
In-Reply-To: <50479@nixpkgs.nixlore.dev>
References: <50479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50479#issuecomment-439555599
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50479&attempt_id=79da9d57-0b56-4f8e-8120-e12e6a5b99c9)

Attempted: curl

Partial log (click to expand)
```
patching script interpreter paths in /nix/store/mwy1zd9x0k22acqa87b95s4p3py48ck8-curl-7.62.0-man
checking for references to /build in /nix/store/mwy1zd9x0k22acqa87b95s4p3py48ck8-curl-7.62.0-man...
shrinking RPATHs of ELF executables and libraries in /nix/store/c7sfdlkihgr0azdca605sgl0s734hxn9-curl-7.62.0-devdoc
gzipping man pages under /nix/store/c7sfdlkihgr0azdca605sgl0s734hxn9-curl-7.62.0-devdoc/share/man/
patching script interpreter paths in /nix/store/c7sfdlkihgr0azdca605sgl0s734hxn9-curl-7.62.0-devdoc
checking for references to /build in /nix/store/c7sfdlkihgr0azdca605sgl0s734hxn9-curl-7.62.0-devdoc...
shrinking RPATHs of ELF executables and libraries in /nix/store/bdz355k7wa4c5dndz33gv95xflvj6jcv-curl-7.62.0-debug
patching script interpreter paths in /nix/store/bdz355k7wa4c5dndz33gv95xflvj6jcv-curl-7.62.0-debug
checking for references to /build in /nix/store/bdz355k7wa4c5dndz33gv95xflvj6jcv-curl-7.62.0-debug...
/nix/store/kn6n6l4dz9aigcbdymgi4x33xm60b6nn-curl-7.62.0-bin
```
