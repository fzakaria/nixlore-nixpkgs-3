From: "skyethepinkcat" <skyethepinkcat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonarr: 5.0.0.2997 -> 5.0.0.3190
Date: Sun, 27 Dec 2026 17:05:51 +0000
Message-ID: <602958.c8125769955@nixpkgs.nixlore.dev>
In-Reply-To: <602958@nixpkgs.nixlore.dev>
References: <602958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602958#issuecomment-8125769955
X-GitHub-Login: skyethepinkcat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, weird. My first build worked, but when I run with --check:

```
error: derivation '6qg3wrg03iwfigr5kr2zhb9q888qnh1k-sonarr-5.0.0.3190.drv' may not be deterministic: outputs differ
         output '/nix/store/4xxk87dc7wq3xl90sddiwz34bnfwkpjp-sonarr-5.0.0.3190' differs
```
