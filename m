From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go: skip flaky os/exec TestExtraFiles
Date: Sun, 16 Sep 2018 09:12:33 +0000
Message-ID: <46706.c421729111@nixpkgs.nixlore.dev>
In-Reply-To: <46706@nixpkgs.nixlore.dev>
References: <46706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46706#issuecomment-421729111
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.46706&attempt_id=28232411-7817-478f-92fb-cf03d3582f71)

Attempted: pkgsi686Linux.go_1_11

Partial log (click to expand)
```
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
cannot find section .dynamic
/nix/store/f9k4haf4ld34zkhxw378l4978310w5ws-go-1.11
```
