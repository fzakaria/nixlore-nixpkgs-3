From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add documentation for nixpkgs.config settings
Date: Sun, 25 Jan 2015 13:12:28 +0000
Message-ID: <5953.c71372394@nixpkgs.nixlore.dev>
In-Reply-To: <5953@nixpkgs.nixlore.dev>
References: <5953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5953#issuecomment-71372394
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:beer: That's a good start. We have to document how it's used outside of NixOS. 

So given a file `~/.nixpkgs/config.nix`, you can declare:

```
{
  allowUnfree = true;
}
```
