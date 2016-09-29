From: "eikek" <eikek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pass show -c doesn't copy to clipboard
Date: Thu, 29 Sep 2016 07:51:13 +0000
Message-ID: <17296.c250395846@nixpkgs.nixlore.dev>
In-Reply-To: <17296@nixpkgs.nixlore.dev>
References: <17296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17296#issuecomment-250395846
X-GitHub-Login: eikek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, this is strange then. I tested it like this:

```
pass show -c some/entry
xclip -o -selection clipboard
```

I can use all my pass key bindings as before, too. So for me it works :) The version I reported is the output from `nixos-version`.
