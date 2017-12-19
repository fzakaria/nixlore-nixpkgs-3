From: "puffnfresh" <puffnfresh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: Different versions of text from transitive package from Turtle vs direct use
Date: Tue, 19 Dec 2017 12:09:31 +0000
Message-ID: <32837.c352731534@nixpkgs.nixlore.dev>
In-Reply-To: <32837@nixpkgs.nixlore.dev>
References: <32837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32837#issuecomment-352731534
X-GitHub-Login: puffnfresh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Your code just has a type error, right?

Changing the input to this works:

```haskell
echo "Data.Text.unpack $ Turtle.format \"a\""
```
