From: "mucaho" <mucaho@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Grass: build fails (missing dependency FFTW)
Date: Fri, 26 Feb 2016 06:16:17 +0000
Message-ID: <9160.c189128375@nixpkgs.nixlore.dev>
In-Reply-To: <9160@nixpkgs.nixlore.dev>
References: <9160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9160#issuecomment-189128375
X-GitHub-Login: mucaho
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pSub 
Grass successfully compiles and runs - as fixed by #9931.

Still wasn't able to use Grass geo-algorithms from QGIS even after that PR was merged.
Seems like this is a very specific use-case, if there will be any need in future for someone else, this could be investigated further?
