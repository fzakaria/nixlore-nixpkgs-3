From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.lib.inNixShell giving false positives
Date: Tue, 25 Aug 2015 10:37:30 +0000
Message-ID: <9438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9438
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was deploying a haskell app with nix-shell -p nixopsUnstable using following command:

```
[nix-shell:~/dev/nixops-deployments/avokado]$ nixops deploy -d avokado-production -I `pwd`
```

and clearly haskell default.nix wanted to build `.env` because I was in nix-shell. Not really sure how to approach this, but just making sure we have an issue for it.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9438
