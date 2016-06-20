From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: missing zsh completions
Date: Mon, 20 Jun 2016 08:55:39 +0000
Message-ID: <10572.c227085819@nixpkgs.nixlore.dev>
In-Reply-To: <10572@nixpkgs.nixlore.dev>
References: <10572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10572#issuecomment-227085819
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
MANPATH=$(man --path)
```

is another workaround for the man completion. It would be nice to get the zsh completion function to use `man --path`  if the other means fail. (this is what bash does)
