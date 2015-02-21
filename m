From: "miguel-negrao" <miguel-negrao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc-mod not currently compatible with Cabal 1.22
Date: Sat, 21 Feb 2015 14:57:07 +0000
Message-ID: <6496.c75375056@nixpkgs.nixlore.dev>
In-Reply-To: <6496@nixpkgs.nixlore.dev>
References: <6496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6496#issuecomment-75375056
X-GitHub-Login: miguel-negrao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if I do that, then when I do 'cabal build' I get

```
cabal build
cabal: You need to re-run the 'configure' command. The version of Cabal being used has changed (was Cabal-1.18.1.5, now Cabal-1.22.0.0)
```

although ghc-mod then works...
