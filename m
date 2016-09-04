From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rootpy: init at 0.8.3
Date: Sun, 04 Sep 2016 08:34:45 +0000
Message-ID: <18276.c244590616@nixpkgs.nixlore.dev>
In-Reply-To: <18276@nixpkgs.nixlore.dev>
References: <18276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18276#issuecomment-244590616
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ROOT cannot be imported. Is ROOT installed with PyROOT enabled?
builder for ‘/nix/store/5dndrsy22rfhk642jsd2mdmxz9a0p0w8-python3.5-rootpy-0.8.3.drv’ failed with exit code 1
error: build of ‘/nix/store/5dndrsy22rfhk642jsd2mdmxz9a0p0w8-python3.5-rootpy-0.8.3.drv’ failed
The invocation of "nix-build -A python27Packages.rootpy -A python35Packages.rootpy /home/freddy/.nox/nixpkgs" failed
```
