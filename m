From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kube-shell: init at 0.0.21
Date: Wed, 25 Jul 2018 17:28:36 +0000
Message-ID: <43802.c407833379@nixpkgs.nixlore.dev>
In-Reply-To: <43802@nixpkgs.nixlore.dev>
References: <43802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43802#issuecomment-407833379
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43802&attempt_id=235880a6-3407-4d6d-b222-64c410acd54c)

Attempted: kube-shell

Partial log (click to expand)
```
Reading https://pypi.org/simple/kubernetes/
Download error on https://pypi.org/simple/kubernetes/: [Errno -2] Name or service not known -- Some packages may not be found!
Couldn't find index page for 'kubernetes' (maybe misspelled?)
Scanning index of all packages (this may take a while)
Reading https://pypi.org/simple/
Download error on https://pypi.org/simple/: [Errno -2] Name or service not known -- Some packages may not be found!
No local packages or working download links found for kubernetes<3.0.0,>=0.10.0
error: Could not find suitable distribution for Requirement.parse('kubernetes<3.0.0,>=0.10.0')
builder for '/nix/store/mazws7dhrzljh7r50zw72rk2ra977dz0-kube-shell-0.0.21.drv' failed with exit code 1
error: build of '/nix/store/mazws7dhrzljh7r50zw72rk2ra977dz0-kube-shell-0.0.21.drv' failed
```
