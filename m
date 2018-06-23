From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.git-annex-adapter: fix build
Date: Sat, 23 Jun 2018 16:03:12 +0000
Message-ID: <42345.c399689092@nixpkgs.nixlore.dev>
In-Reply-To: <42345@nixpkgs.nixlore.dev>
References: <42345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42345#issuecomment-399689092
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42345&attempt_id=a2bcbeea-14f8-4b3e-bc7d-371e64cfe460)

Attempted: python3Packages.git-annex-adapter

Partial log (click to expand)
```
./nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1767 is still running
  ResourceWarning, source=self)
./nix/store/pz8nl4cnppd3p1cykshcb40mqxjd5yvy-python3-3.6.5/lib/python3.6/subprocess.py:766: ResourceWarning: subprocess 1954 is still running
  ResourceWarning, source=self)
................
----------------------------------------------------------------------
Ran 27 tests in 2.752s

OK
/nix/store/jp3lnqz8rfqwiw8s57kkxqpjs905439b-python3.6-git-annex-adapter-0.2.0
```
