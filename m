From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnupg: 2.2.1 -> 2.2.2
Date: Wed, 15 Nov 2017 15:35:56 +0000
Message-ID: <31360.r76824159@nixpkgs.nixlore.dev>
In-Reply-To: <31360@nixpkgs.nixlore.dev>
References: <31360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31360#pullrequestreview-76824159
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure for system: x86_64-darwin

```
these derivations will be built:
  /nix/store/l1b848dj5bqr5c8vyq0rxw2ammc8ca0d-gnupg-2.2.2.tar.bz2.drv
  /nix/store/cwmz5kwvfm6jb6v3vkrl1h2ymd51x4rc-gnupg-2.2.2.drv
unable to connect to ‘mac1’
unable to open SSH connection to ‘mac1’, trying other available machines...
building path(s) ‘/nix/store/qcg749ajsipw27iz3drbviparx0lg5xb-gnupg-2.2.2.tar.bz2’
error: a ‘x86_64-darwin’ is required to build ‘/nix/store/l1b848dj5bqr5c8vyq0rxw2ammc8ca0d-gnupg-2.2.2.tar.bz2.drv’, but I am a ‘x86_64-linux’
```
