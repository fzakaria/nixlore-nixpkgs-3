From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fixup calibre RPATH stuff
Date: Sat, 03 Jun 2017 20:43:43 +0000
Message-ID: <26209.c306000333@nixpkgs.nixlore.dev>
In-Reply-To: <26209@nixpkgs.nixlore.dev>
References: <26209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26209#issuecomment-306000333
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Thanks for providing the "right" way to do this in nixpkgs. I am however a bit astonished at this "best" solution. `dontInstall = true;` sounds like the installPhase will be skipped. It is a bit counter-intuitive. See my comment in #26345.

@mdorman Would you mind updating your PR ? I, as probably many others, would be glad to see this fixed :-).
