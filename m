From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Really obscure rust crash when compiling seemingly innocent library
Date: Wed, 15 Nov 2017 14:40:54 +0000
Message-ID: <27370.c344612437@nixpkgs.nixlore.dev>
In-Reply-To: <27370@nixpkgs.nixlore.dev>
References: <27370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27370#issuecomment-344612437
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like we're only one version behind? From @matthewbauer's log:

```
checking rustc version... 1.20.0
checking cargo version... 0.22.0
```

Back when I first noticed this, we were on 1.17.
