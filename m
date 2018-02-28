From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tevent: 0.9.30 -> 0.9.35
Date: Wed, 28 Feb 2018 04:40:41 +0000
Message-ID: <36052.c369119623@nixpkgs.nixlore.dev>
In-Reply-To: <36052@nixpkgs.nixlore.dev>
References: <36052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36052#issuecomment-369119623
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36052&attempt_id=e6c3ff4a-8e5c-43b6-80b8-3e2690c02108)

Partial log (click to expand)
```
'install' finished successfully (0.140s)
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35
shrinking /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35/lib/python2.7/site-packages/_tevent.so
shrinking /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35/lib/libtevent.so.0.9.35
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35/lib 
patching script interpreter paths in /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35
checking for references to /tmp/nix-build-tevent-0.9.35.drv-0 in /nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35...
/nix/store/i0wf9rm4gv5l2sd6rfssr7nql1dkpdx4-tevent-0.9.35
```
