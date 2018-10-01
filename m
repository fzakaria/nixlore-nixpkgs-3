From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] uftrace: init at 0.9
Date: Mon, 01 Oct 2018 15:18:53 +0000
Message-ID: <47117.c425946969@nixpkgs.nixlore.dev>
In-Reply-To: <47117@nixpkgs.nixlore.dev>
References: <47117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47117#issuecomment-425946969
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.47117&attempt_id=fc4f1990-4bc0-4c90-a8eb-0130c9f75979)

Attempted: uftrace

Partial log (click to expand)
```
shrinking /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib/libmcount-single.so
shrinking /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib/libmcount-nop.so
shrinking /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib/libmcount-fast.so
shrinking /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib/libmcount-fast-single.so
shrinking /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib/libmcount.so
strip is /nix/store/h0lbngpv6ln56hjj59i6l77vxq25flbz-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/lib  /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9/bin
patching script interpreter paths in /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9
checking for references to /build in /nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9...
/nix/store/k254wdd50acvyv9azfpw61hdzk5fildr-uftrace-0.9
```
