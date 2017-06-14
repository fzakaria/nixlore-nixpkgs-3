From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove types.string
Date: Wed, 14 Jun 2017 13:17:22 +0000
Message-ID: <16750.c308427874@nixpkgs.nixlore.dev>
In-Reply-To: <16750@nixpkgs.nixlore.dev>
References: <16750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16750#issuecomment-308427874
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1. Remove usage in nixpkgs

Scope:

```
$ git grep "types\.string;" | wc -l
205
```

2. Use `builtins.trace` to deprecate it.
3. Remove in next NixOS release
