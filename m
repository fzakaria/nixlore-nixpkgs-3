From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nix-repl: Remove"
Date: Thu, 23 Aug 2018 22:20:50 +0000
Message-ID: <44903.c415589620@nixpkgs.nixlore.dev>
In-Reply-To: <44903@nixpkgs.nixlore.dev>
References: <44903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44903#issuecomment-415589620
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge this? This change is in unstable now, and I'm getting

```
error: undefined variable 'nix-repl' at /home/infinisil/cfg/config/new-modules/console.nix:35:7
(use '--show-trace' to show detailed location information)
error: unable to build all machine configurations
```

Now because I know what's going on and know that there's `nix repl` too, I know what to do, but I doubt that's the case for everybody.

I can also open a PR to change it to a `throw` if that's preferred
