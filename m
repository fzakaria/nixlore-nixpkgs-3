From: "4levels" <4levels@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOps deploy build fails when using +1000 keys - bash argument list too long
Date: Fri, 21 Apr 2017 09:59:40 +0000
Message-ID: <25057.c296149345@nixpkgs.nixlore.dev>
In-Reply-To: <25057@nixpkgs.nixlore.dev>
References: <25057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25057#issuecomment-296149345
X-GitHub-Login: 4levels
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @domenkozar ,

I just added 1 single line, in the branch nixos-16.09 as that's the one I'm using..

```
passAsFile = [ "buildCommand" ];
```

here: https://github.com/4levels/nixpkgs-channels/blob/nixos-16.09/nixos/modules/system/activation/top-level.nix#L105

Or was I supposed to replace "buildCommand" with something else?  I'm on totally uncharted territory here ;-)
