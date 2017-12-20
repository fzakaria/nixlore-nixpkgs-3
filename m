From: "markus1189" <markus1189@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Wed, 20 Dec 2017 06:40:18 +0000
Message-ID: <32837.c352978610@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352978610
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah got it, I had to also remove

```
rm -r ~/.ghc/x86_64-linux-8.0.2
```

Then it worked.

Thanks for the analysis and fix!
