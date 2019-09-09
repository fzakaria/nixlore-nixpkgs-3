From: "c0deaddict" <c0deaddict@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sonic-pi: fix qt wrapper
Date: Mon, 09 Sep 2019 14:07:43 +0000
Message-ID: <68309.c529492211@nixpkgs.nixlore.dev>
In-Reply-To: <68309@nixpkgs.nixlore.dev>
References: <68309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68309#issuecomment-529492211
X-GitHub-Login: c0deaddict
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you change
> 
> ```
> supercollider = libsForQt5.callPackage ../../../development/interpreters/supercollider
> ```
> 
> to
> 
> ```
> supercollider_single_prec = supercollider.override {  fftw = fftwSinglePrec; };
> ```

done!
