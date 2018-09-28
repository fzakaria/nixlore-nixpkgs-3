From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librelp: 1.2.17 -> 1.2.18
Date: Fri, 28 Sep 2018 20:39:33 +0000
Message-ID: <47014.c425559236@nixpkgs.nixlore.dev>
In-Reply-To: <47014@nixpkgs.nixlore.dev>
References: <47014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47014#issuecomment-425559236
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47014&attempt_id=4773f087-25f5-4fb2-819a-8dfcee454a9f)

Attempted: rsyslog

Partial log (click to expand)
```
shrinking /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/lib/rsyslog/lmgssutil.so
shrinking /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/sbin/rsyslogd
shrinking /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/bin/logctl
shrinking /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/bin/rscryutil
gzipping man pages under /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/share/man/
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/lib  /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/bin  /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/sbin
patching script interpreter paths in /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0
checking for references to /build in /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0...
moving /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/sbin/* to /nix/store/sws59g1mzhhg5rngm4afb651jy88kkn2-rsyslog-8.37.0/bin
```
