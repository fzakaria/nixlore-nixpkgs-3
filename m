From: "DerGuteMoritz" <DerGuteMoritz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Place stumpish from stumpwm's contrib in bin/
Date: Thu, 02 Jan 2014 19:24:54 +0000
Message-ID: <1451.c31477164@nixpkgs.nixlore.dev>
In-Reply-To: <1451@nixpkgs.nixlore.dev>
References: <1451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1451#issuecomment-31477164
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, it seems that it needs a dependency on `xprop`. I for one didn't install that explicitly on my system but I guess it's pulled in by enabling X? Anyway, I will come up with a patch, thanks for the feedback!
