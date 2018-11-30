From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pgcli: 2.0.0 -> 2.0.1
Date: Fri, 30 Nov 2018 08:25:08 +0000
Message-ID: <51269.c443127988@nixpkgs.nixlore.dev>
In-Reply-To: <51269@nixpkgs.nixlore.dev>
References: <51269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51269#issuecomment-443127988
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.51269&attempt_id=95d4b48d-e382-47b3-8e7a-5940a5963367)

Attempted: pgcli

Partial log (click to expand)
```
adding 'pgcli-2.0.1.dist-info/RECORD'
removing build/bdist.linux-x86_64/wheel
installing
/build/pgcli-2.0.1/dist /build/pgcli-2.0.1
Processing ./pgcli-2.0.1-py2-none-any.whl
Collecting prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
  Could not find a version that satisfies the requirement prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1) (from versions: )
No matching distribution found for prompt-toolkit<2.1.0,>=2.0.6 (from pgcli==2.0.1)
builder for '/nix/store/l4g7vl74zixpmfqvx7vknswzdlrpkvph-pgcli-2.0.1.drv' failed with exit code 1
error: build of '/nix/store/l4g7vl74zixpmfqvx7vknswzdlrpkvph-pgcli-2.0.1.drv' failed
```
