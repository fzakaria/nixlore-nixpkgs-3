From: "ALameLlama" <ALameLlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aspell cannot find installed dictionaries when using nix-shell
Date: Wed, 30 Jul 2025 12:03:25 +0000
Message-ID: <34308.c3135987884@nixpkgs.nixlore.dev>
In-Reply-To: <34308@nixpkgs.nixlore.dev>
References: <34308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34308#issuecomment-3135987884
X-GitHub-Login: ALameLlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I know this is an old thread but I tried to install multiple languages inside of a nix shell
```
            (aspellWithDicts (
              dicts: with dicts; [
                en
                en-computers
                en-science
              ]
            ))
```

and when I run `aspell dump dicts` I get a bunch of it's missing en-computers and en-science
