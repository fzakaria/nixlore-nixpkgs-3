From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] adoptopenjdk-openj9-bin: 11 -> 11.0.1 [Critical security fixes]
Date: Fri, 09 Nov 2018 09:26:50 +0000
Message-ID: <49689.c437301309@nixpkgs.nixlore.dev>
In-Reply-To: <49689@nixpkgs.nixlore.dev>
References: <49689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49689#issuecomment-437301309
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.49689&attempt_id=ccf6ce21-b76b-418e-84db-6deac4144f49)

Attempted: adoptopenjdk-jre-openj9-bin-11, adoptopenjdk-openj9-bin-11

Partial log (click to expand)
```
shrinking /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/bin/jdb
shrinking /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/bin/javadoc
shrinking /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/bin/jdeps
shrinking /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/bin/pack200
shrinking /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/bin/jrunscript
gzipping man pages under /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1/share/man/
patching script interpreter paths in /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1
checking for references to /build in /nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1...
/nix/store/sl7smq89wn52176ny237snc9aibkyjgw-adoptopenjdk-jre-openj9-bin-11.0.1
/nix/store/cmrqw0i9k8ln94d1749a197lz0r3fxn9-adoptopenjdk-openj9-bin-11.0.1
```
