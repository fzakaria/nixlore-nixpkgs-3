From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect on non-NixOS
Date: Thu, 19 Aug 2021 11:03:40 +0000
Message-ID: <29064.c901820660@nixpkgs.nixlore.dev>
In-Reply-To: <29064@nixpkgs.nixlore.dev>
References: <29064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29064#issuecomment-901820660
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If anyone is hitting this with Haskell `stack` on non-NixOS distros, just use the nix integration for Stack:

Put:

```
nix:
  enable: true
```

in your `~/.stack/config.yaml` or project specific `stack.yaml` and you're done.
