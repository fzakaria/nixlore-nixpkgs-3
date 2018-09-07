From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calamares: 3.2.1 -> 3.2.2
Date: Fri, 07 Sep 2018 10:19:03 +0000
Message-ID: <46307.c419394155@nixpkgs.nixlore.dev>
In-Reply-To: <46307@nixpkgs.nixlore.dev>
References: <46307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46307#issuecomment-419394155
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46307&attempt_id=ed05505a-8321-4f04-9bde-6828919b7676)

Attempted: calamares

Partial log (click to expand)
```
shrinking /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/lib/calamares/modules/dracutlukscfg/libcalamares_job_dracutlukscfg.so
shrinking /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/lib/calamares/modules/contextualprocess/libcalamares_job_contextualprocess.so
shrinking /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/lib/libcalamares.so.3.2.2
gzipping man pages under /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/share/man/
strip is /nix/store/y4ymnvgxygpq05h03kyzbj572zmh6zla-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/lib  /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2/bin
patching script interpreter paths in /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2
checking for references to /build in /nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2...
postPatchMkspecs
/nix/store/8xzw1brn7ssazv4npb1q0fc7hqyib5vp-calamares-3.2.2
```
