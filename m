From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update default version of gnupg to 2.1.x
Date: Sun, 04 Sep 2016 16:01:38 +0000
Message-ID: <14012.c244611548@nixpkgs.nixlore.dev>
In-Reply-To: <14012@nixpkgs.nixlore.dev>
References: <14012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14012#issuecomment-244611548
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upgrading to 16.09 now yields:

```
trace: warning: The option definition `services.xserver.startGnuPGAgent' in `/etc/nixos/configuration.nix' no longer has any effect; please remove it.
See the 16.03 release notes for more information.
```
