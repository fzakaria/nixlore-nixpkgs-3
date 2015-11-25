From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ihaskell-widgets doesn't build
Date: Wed, 25 Nov 2015 17:23:07 +0000
Message-ID: <10245.c159679579@nixpkgs.nixlore.dev>
In-Reply-To: <10245@nixpkgs.nixlore.dev>
References: <10245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10245#issuecomment-159679579
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package has a syntax error in its markup:

```
src/IHaskell/Display/Widgets/Types.hs:62:1:
    parse error on input ‘import’
```

That should be fixed upstream.
