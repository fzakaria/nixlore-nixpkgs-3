From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnulib is broken on darwin
Date: Tue, 31 May 2016 12:10:55 +0000
Message-ID: <15849.c222670024@nixpkgs.nixlore.dev>
In-Reply-To: <15849@nixpkgs.nixlore.dev>
References: <15849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15849#issuecomment-222670024
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK. The fraction of users other than Linux+Darwin seems very low, so the importance of the decision seems also low.

> We have a version of "gnulib" in all-packages.nix. Is there a way to force packages to use our version?

That's probably not going to work. AFAIK it's customary to bundle gnulib and depend internally on particular versions. It doesn't seem meant to be "shared" (meaning most users using the same version).
