From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] glibc: don't use bootstrap libgcc_s
Date: Tue, 30 Oct 2018 20:25:35 +0000
Message-ID: <36948.c434456351@nixpkgs.nixlore.dev>
In-Reply-To: <36948@nixpkgs.nixlore.dev>
References: <36948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36948#issuecomment-434456351
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36948&attempt_id=1f99bbf7-ae84-48b6-848d-02f374e2ccdb)

Attempted: glibc

Partial log (click to expand)
```
checking for references to /build in /nix/store/piz8v941yvm8f3rnp4d8axgrj181sa9z-glibc-2.27-bin...
cannot find section .dynamic
cannot find section .dynamic
moving /nix/store/piz8v941yvm8f3rnp4d8axgrj181sa9z-glibc-2.27-bin/sbin/* to /nix/store/piz8v941yvm8f3rnp4d8axgrj181sa9z-glibc-2.27-bin/bin
checking for references to /build in /nix/store/1hml9h7n9r77nykknirgbmlv663s8fpb-glibc-2.27-dev...
could not find build ID of /nix/store/3hq78q7jndjskan4zjs94xb8jrslzagm-glibc-2.27-static/lib/libmcheck.a, skipping
checking for references to /build in /nix/store/3hq78q7jndjskan4zjs94xb8jrslzagm-glibc-2.27-static...
wrong ELF type
checking for references to /build in /nix/store/nwxr4namp4x3f6j3sdm37zcjg7dnmy8x-glibc-2.27-debug...
/nix/store/ayvcjm04nballwknpg9igl6kj2gaq0rk-glibc-2.27
```
