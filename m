From: "Pitometsu" <Pitometsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MOC: (81!) Resampling not supported!
Date: Sun, 22 Nov 2015 01:36:18 +0000
Message-ID: <11169.c158699002@nixpkgs.nixlore.dev>
In-Reply-To: <11169@nixpkgs.nixlore.dev>
References: <11169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11169#issuecomment-158699002
X-GitHub-Login: Pitometsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can add:

``` nix
, samplerateSupport ? true, libsamplerate
```

and

``` nix
++ opt samplerateSupport libsamplerate
```
