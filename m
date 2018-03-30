From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buku: 3.6 -> 3.7
Date: Fri, 30 Mar 2018 05:27:01 +0000
Message-ID: <38104.c377448733@nixpkgs.nixlore.dev>
In-Reply-To: <38104@nixpkgs.nixlore.dev>
References: <38104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38104#issuecomment-377448733
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38104&attempt_id=2988b2c5-7b10-4675-b17d-9e5991057126)

Attempted: buku

Partial log (click to expand)
```
Reading https://pypi.python.org/simple/pytest/
Download error on https://pypi.python.org/simple/pytest/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't retrieve index page for 'pytest'
Scanning index of all packages (this may take a while)
Reading https://pypi.python.org/simple/
Download error on https://pypi.python.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for pytest==3.4.2
error: Could not find suitable distribution for Requirement.parse('pytest==3.4.2')
builder for '/nix/store/4jcnwb1j41mr0hcz98ilydzj22hqxn8h-buku-3.7.drv' failed with exit code 1
error: build of '/nix/store/4jcnwb1j41mr0hcz98ilydzj22hqxn8h-buku-3.7.drv' failed
```
