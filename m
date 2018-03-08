From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] behave: 1.2.5 -> 1.2.6
Date: Thu, 08 Mar 2018 09:23:54 +0000
Message-ID: <36359.c371429737@nixpkgs.nixlore.dev>
In-Reply-To: <36359@nixpkgs.nixlore.dev>
References: <36359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36359#issuecomment-371429737
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36359&attempt_id=31c00f59-6e30-41d2-b507-40db247bb1bd)

Partial log (click to expand)
```
......Collecting traceback2; python_version < "3.0" (from behave==1.2.6)
  Could not find a version that satisfies the requirement traceback2; python_version < "3.0" (from behave==1.2.6) (from versions: )
No matching distribution found for traceback2; python_version < "3.0" (from behave==1.2.6)
...builder for ‘/nix/store/w2avpply2xcnp9vnl3jab2cxidpvqbp1-behave-1.2.6.drv’ failed with exit code 1
.............. [ 71%]
.....................                                                    [ 82%]
tests/test_parse_util.py .................................               [100%]

========================== 192 passed in 1.93 seconds ==========================
error: build of ‘/nix/store/s0zy03sjw77rvi4yhlfv18xxbzalklkx-papis-0.5.3.drv’, ‘/nix/store/w2avpply2xcnp9vnl3jab2cxidpvqbp1-behave-1.2.6.drv’ failed
```
