From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matio: 1.5.10 -> 1.5.11
Date: Fri, 09 Mar 2018 08:26:37 +0000
Message-ID: <36616.c371745994@nixpkgs.nixlore.dev>
In-Reply-To: <36616@nixpkgs.nixlore.dev>
References: <36616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36616#issuecomment-371745994
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36616&attempt_id=d3db0cbf-4e7c-4a8d-a835-faaa6abdd21d)

Partial log (click to expand)
```
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/mkdir -p '/nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11/lib/pkgconfig'
 /nix/store/6b3jzg40vibmrjg85i46vvidyy915428-coreutils-8.29/bin/install -c -m 644 matio.pc '/nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11/lib/pkgconfig'
make[2]: Leaving directory '/private/tmp/nix-build-matio-1.5.11.drv-0/matio-1.5.11'
make[1]: Leaving directory '/private/tmp/nix-build-matio-1.5.11.drv-0/matio-1.5.11'
post-installation fixup
gzipping man pages under /nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11/share/man/
strip is /nix/store/4sdh09gmvl15cy0zb6i7mbvxh5syz206-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11/lib  /nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11/bin
patching script interpreter paths in /nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11
/nix/store/5i0lfbmjggxmkdcydq31w1d2vn3szxx5-matio-1.5.11
```
