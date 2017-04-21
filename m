From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 10:37:47 +0000
Message-ID: <25057.c296157283@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296157283
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm giving it another try, this time with
```
passAsFile = [ "buildCommand" "activationScript" ];
```
after removing the previous try with buildCommandPath

https://github.com/4levels/nixpkgs-channels/blob/nixos-16.09/nixos/modules/system/activation/top-level.nix#L105

New test running...
