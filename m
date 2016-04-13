From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: glibc: can't cross compile
Date: Wed, 13 Apr 2016 19:20:17 +0000
Message-ID: <14664.c209605952@nixpkgs.nixlore.dev>
In-Reply-To: <14664@nixpkgs.nixlore.dev>
References: <14664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14664#issuecomment-209605952
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow, aggravating. Is there a reason why cross builds are neglected like this? It seems to me that the extra effort for keeping everything cross-buildable should be almost negligible--pretty much just maintaining (native/)buildInputs.

Should I bother trying to submit fixes to get that jobset a healthier shade of green?

I think I'll just use those tarballs and build natively, for now.
