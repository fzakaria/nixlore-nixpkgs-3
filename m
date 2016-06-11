From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: supercollider: Emacs as dependency?
Date: Sat, 11 Jun 2016 18:37:24 +0000
Message-ID: <16150.c225382391@nixpkgs.nixlore.dev>
In-Reply-To: <16150@nixpkgs.nixlore.dev>
References: <16150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16150#issuecomment-225382391
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the supercollider expression:

``` nix
{ # ...
  buildInputs = [ 
    gcc libjack2 libsndfile fftw curl libXt qt readline ]
    ++ optional useSCEL emacs;
}
```

Note the use of `optional`.
