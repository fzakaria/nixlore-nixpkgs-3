From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] eid-mw: 4.1.9 -> 4.4.1
Date: Tue, 29 May 2018 11:37:48 +0000
Message-ID: <40237.c392745713@nixpkgs.nixlore.dev>
In-Reply-To: <40237@nixpkgs.nixlore.dev>
References: <40237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40237#issuecomment-392745713
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40237&attempt_id=b057c96f-e400-4034-9185-177a76a160db)

Attempted: eid-mw

Partial log (click to expand)
```
shrinking /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/libexec/beid-badpin
shrinking /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/libexec/beid-askaccess
shrinking /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/libexec/beid-spr-askpin
shrinking /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/libexec/beid-spr-changepin
shrinking /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/bin/.eid-viewer-wrapped
strip is /nix/store/b0zlxla7dmy1iwc3g459rjznx59797xy-binutils-2.28.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/lib  /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/libexec  /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/bin
patching script interpreter paths in /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1
/nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1/bin/eid-nssdb: interpreter directive changed from "/bin/sh" to "/nix/store/zqh3l3lyw32q1ayb15bnvg9f24j5v2p0-bash-4.4-p12/bin/sh"
checking for references to /build in /nix/store/zfz2d6lwsxfr4fkisblzlj500zfmn460-eid-mw-4.4.1...
```
