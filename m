From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papis: 0.7.5 -> 0.8.1
Date: Wed, 27 Feb 2019 20:44:04 +0000
Message-ID: <56463.c468022758@nixpkgs.nixlore.dev>
In-Reply-To: <56463@nixpkgs.nixlore.dev>
References: <56463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56463#issuecomment-468022758
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like you already did the 0.8.1 bump and shell completion for zsh works once I followed the docs :innocent:.

LGTM!

FWIW, for zsh completion add this to your `.zshrc` or so:

```
eval "$(_PAPIS_COMPLETE=source_zsh papis)"
```

Not the nix-iest but does the trick! :)
