From: "adnelson" <adnelson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin: gfortran: add needed inputs, patches, flags and other fixes
Date: Sun, 25 Oct 2015 16:30:25 +0000
Message-ID: <10532.c150939176@nixpkgs.nixlore.dev>
In-Reply-To: <10532@nixpkgs.nixlore.dev>
References: <10532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10532#issuecomment-150939176
X-GitHub-Login: adnelson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was created because the previous gfortran was a parameterization of gcc, which was a very complicated and somewhat impenetrable nix function involving several layers of wrappers and who knows what else. This expression built correctly for me on several different darwin machines; I wasn't aware it wasn't working. But the ability for @datakurre to easily create the necessary patches, is one of the benefits of the separate-file approach :)
