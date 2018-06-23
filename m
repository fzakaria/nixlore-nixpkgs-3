From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.clustershell: init at 1.8
Date: Sat, 23 Jun 2018 16:13:02 +0000
Message-ID: <40959.c399689787@nixpkgs.nixlore.dev>
In-Reply-To: <40959@nixpkgs.nixlore.dev>
References: <40959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40959#issuecomment-399689787
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.40959&attempt_id=25f59f78-6fbd-418f-8748-9b2cacdf6883)

Attempted: python2.pkgs.clustershell, python3.pkgs.clustershell

Partial log (click to expand)
```
test ExecWorker with an error command on localhost ... ok
test ExecWorker reverse copying with wrong directory ... ok
test ExecWorker with a command using shell syntax ... ok

----------------------------------------------------------------------
Ran 645 tests in 154.420s

OK
/nix/store/apklh6z2xpybv0vk14qa1dza2g1fafnz-python2.7-ClusterShell-1.8
/nix/store/3byyplng785rb801zfd457rqdp2l4hsw-python3.6-ClusterShell-1.8
```
