From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilix: 1.8.1 -> 1.8.3
Date: Mon, 20 Aug 2018 13:23:14 +0000
Message-ID: <45379.c414314844@nixpkgs.nixlore.dev>
In-Reply-To: <45379@nixpkgs.nixlore.dev>
References: <45379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45379#issuecomment-414314844
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unexpected error: command failed with exit code 1 on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45379&attempt_id=fd260b34-12d7-4554-9c19-36305fce8023)

Attempted: tilix

Partial log (click to expand)
```

Total Test time (real) =  43.25 sec
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/5wb6538z2g46wdzs62mjldw8za3ym41v-ldcUnittests-1.11.0
strip is /nix/store/553rihc190vsyy8b22iqcq25a6489h8y-binutils-2.30/bin/strip
patching script interpreter paths in /nix/store/5wb6538z2g46wdzs62mjldw8za3ym41v-ldcUnittests-1.11.0
checking for references to /build in /nix/store/5wb6538z2g46wdzs62mjldw8za3ym41v-ldcUnittests-1.11.0...
warning: path '/nix/store/5wb6538z2g46wdzs62mjldw8za3ym41v-ldcUnittests-1.11.0' claims to be content-addressed but isn't
error: unexpected end-of-file
```
