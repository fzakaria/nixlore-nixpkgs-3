From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build "libarchive" from source (hash problem)
Date: Wed, 09 Aug 2017 18:20:22 +0000
Message-ID: <27878.c321339492@nixpkgs.nixlore.dev>
In-Reply-To: <27878@nixpkgs.nixlore.dev>
References: <27878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27878#issuecomment-321339492
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

libarchive has been bumped to 3.3.1 in master, which does not need the patch with the wrong hash. I'm not sure if that should be backported, or if the patch has should be changed. Perhaps you can open a PR?

3d68de060808f04349538be4e63cde501cd53b0as should be replaced with 0p1w1ikafkhb0lzsplpsks0zm0plxkn1mgnvwm5jvaqinw4l8db3 in the libarchive derivation.
