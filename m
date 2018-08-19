From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 22:03:50 +0000
Message-ID: <45323.c414159200@nixpkgs.nixlore.dev>
In-Reply-To: <45323@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#issuecomment-414159200
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45323&attempt_id=92770a83-c2bb-49b9-8699-21b3c46683ed)

Attempted: ydiff

Partial log (click to expand)
```
python  ./ydiff -c always                < tests/svn/in.diff              PASS
python  ./ydiff -c always -s             < tests/svn/in.diff              PASS
python  ./ydiff -c always -s -w70        < tests/svn/in.diff              PASS
python  ./ydiff -c always -s -w70 --wrap < tests/svn/in.diff              PASS
python  ./ydiff -c auto                  < tests/svn/in.diff              PASS
python  ./ydiff -c auto -s               < tests/svn/in.diff              PASS
python  ./ydiff -c auto -s -w70          < tests/svn/in.diff              PASS
python  ./ydiff -c auto -s -w70 --wrap   < tests/svn/in.diff              PASS
All 102 tests passed.
/nix/store/q23h2ywfd6k9s1j6b0kz5bwv9pa2p2w3-ydiff-1.1
```
