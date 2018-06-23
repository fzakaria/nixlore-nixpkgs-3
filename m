From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sat, 23 Jun 2018 16:19:34 +0000
Message-ID: <40959.c399690184@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-399690184
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=505d41f7-1806-4354-bef2-a6b242665da6)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
test ExecWorker with an error command on localhost ... ok
test ExecWorker reverse copying with wrong directory ... ok
test ExecWorker with a command using shell syntax ... ok

----------------------------------------------------------------------
Ran 645 tests in 721.520s

OK
/nix/store/lqcvww37ygkszsmphzjcxg1mz2dgm8j6-python2.7-ClusterShell-1.8
/nix/store/bfci1aynswdd0yw3kyasbvnq4fqy0khj-python3.6-ClusterShell-1.8
```
