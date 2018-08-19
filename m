From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ydiff: init at 1.1
Date: Sun, 19 Aug 2018 21:36:54 +0000
Message-ID: <45323.c414157714@nixpkgs.nixlore.dev>
In-Reply-To: <45323@nixpkgs.nixlore.dev>
References: <45323@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45323#issuecomment-414157714
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.45323&attempt_id=e17ecadc-632d-4c94-9936-4eab34a09371)

Attempted: ydiff

Partial log (click to expand)
```
python3 ./ydiff -c always                < tests/svn/in.diff              PASS
python3 ./ydiff -c always -s             < tests/svn/in.diff              PASS
python3 ./ydiff -c always -s -w70        < tests/svn/in.diff              PASS
python3 ./ydiff -c always -s -w70 --wrap < tests/svn/in.diff              PASS
python3 ./ydiff -c auto                  < tests/svn/in.diff              PASS
python3 ./ydiff -c auto -s               < tests/svn/in.diff              PASS
python3 ./ydiff -c auto -s -w70          < tests/svn/in.diff              PASS
python3 ./ydiff -c auto -s -w70 --wrap   < tests/svn/in.diff              PASS
All 102 tests passed.
/nix/store/n40migwsf1ls95sh6k2ajlh5drbca4qj-ydiff-1.1
```
