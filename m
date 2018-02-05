From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell-ide-engine broken
Date: Mon, 05 Feb 2018 21:37:36 +0000
Message-ID: <34447.c363229728@nixpkgs.nixlore.dev>
In-Reply-To: <34447@nixpkgs.nixlore.dev>
References: <34447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34447#issuecomment-363229728
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hie-nix works well, @domenkozar! What should be done about the current `haskell-ide-engine`? Maybe we could replace it with something like

```nix
throw ''
  Due to its constant breakage, haskell-ide-engine is currently only well
  supported unofficially through https://github.com/domenkozar/hie-nix
''
```
