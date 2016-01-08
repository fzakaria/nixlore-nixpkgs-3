From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkg: no space left on devace
Date: Fri, 08 Jan 2016 17:01:02 +0000
Message-ID: <12240.c170055705@nixpkgs.nixlore.dev>
In-Reply-To: <12240@nixpkgs.nixlore.dev>
References: <12240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12240#issuecomment-170055705
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mogorman now for nix-shell have only one warning:

```
> nix-shell --show-trace --run 'zsh'
warning: dumping very large path (> 256 MiB); this may run out of memory
>_
```
