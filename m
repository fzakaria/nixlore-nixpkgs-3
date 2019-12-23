From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] WIP: pms: init at 0.42
Date: Mon, 23 Dec 2019 13:49:22 +0000
Message-ID: <76188.c568480463@nixpkgs.nixlore.dev>
In-Reply-To: <76188@nixpkgs.nixlore.dev>
References: <76188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76188#issuecomment-568480463
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error is:

```
$ nix-build -A pms
these derivations will be built:
  /nix/store/c03q6swidr4ziqib3z4vhkzs6g23amc1-pms-0.42-go-modules.drv
  /nix/store/fk0dpczhf39qkz13x5y4a2qsih8h7n38-pms-0.42.drv
building '/nix/store/c03q6swidr4ziqib3z4vhkzs6g23amc1-pms-0.42-go-modules.drv'...
unpacking sources
unpacking source archive /nix/store/vmw9qfadynclkyfjihvrb5xizimp2qj0-source
source root is source
patching sources
configuring
building
go mod download: no modules specified (see 'go help mod download')
builder for '/nix/store/c03q6swidr4ziqib3z4vhkzs6g23amc1-pms-0.42-go-modules.drv' failed with exit code 1
cannot build derivation '/nix/store/fk0dpczhf39qkz13x5y4a2qsih8h7n38-pms-0.42.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fk0dpczhf39qkz13x5y4a2qsih8h7n38-pms-0.42.drv' failed
```
