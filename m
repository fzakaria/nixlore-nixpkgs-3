From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] seafile-client: 6.2.1 -> 6.2.2
Date: Thu, 12 Jul 2018 08:47:57 +0000
Message-ID: <43407.c404438431@nixpkgs.nixlore.dev>
In-Reply-To: <43407@nixpkgs.nixlore.dev>
References: <43407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43407#issuecomment-404438431
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43407&attempt_id=bf452d53-c71d-4ce3-bd0c-2ad40251c82a)

Attempted: seafile-client, seafile-shared

Partial log (click to expand)
```
shrinking RPATHs of ELF executables and libraries in /nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2
shrinking /nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2/bin/.seafile-applet-wrapped
strip is /nix/store/4qvrxzxa535y8304mk195x50b6p9607d-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2/bin 
patching script interpreter paths in /nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2
checking for references to /tmp/nix-build-seafile-client-6.2.2.drv-0 in /nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2...
postPatchMkspecs
postPatchMkspecs
/nix/store/0s31nrw27spimyzxvl7kcg5n0k497pqm-seafile-client-6.2.2
/nix/store/db9sqdyjf3lhyrxkwvxgddyhx08c0i29-seafile-shared-6.2.2
```
