From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC 7.6.x can't run Haddock on Darwin
Date: Tue, 02 Jun 2015 15:04:12 +0000
Message-ID: <8129.c107985025@nixpkgs.nixlore.dev>
In-Reply-To: <8129@nixpkgs.nixlore.dev>
References: <8129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8129#issuecomment-107985025
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so changing `useCpphs ? true` results in this error:

```
cpphs: macro MIN_VERSION_template_haskell expected 3 arguments, but was given 0
```

This happened when trying to build `reflection-1.5.2.1`
