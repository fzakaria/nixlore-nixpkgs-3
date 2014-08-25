From: "hsenag" <hsenag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Ghc742 network
Date: Mon, 25 Aug 2014 09:08:45 +0000
Message-ID: <3770.c53242731@nixpkgs.nixlore.dev>
In-Reply-To: <3770@nixpkgs.nixlore.dev>
References: <3770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3770#issuecomment-53242731
X-GitHub-Login: hsenag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry, should have included more details in the commit message.

haskellPackages_ghc742.cabalInstall_0_14_0 fails with
```
Distribution/Client/BuildReports/Upload.hs:54:38:
    Couldn't match expected type `Maybe b0' with actual type `URI'
    In the return type of a call of `relativeTo'
    In a stmt of a 'do' block: relativeTo rel uri
    In the expression:
      do { rel <- parseRelativeReference location;
           relativeTo rel uri }
```
