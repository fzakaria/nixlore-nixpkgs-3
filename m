From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edid-generator: init at unstable-2018-03-15
Date: Sat, 12 Mar 2022 11:52:01 +0000
Message-ID: <81200.c1065869319@nixpkgs.nixlore.dev>
In-Reply-To: <81200@nixpkgs.nixlore.dev>
References: <81200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81200#issuecomment-1065869319
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't this package actually install the edid-generator script as well @flokli? That was my expectation.

Yeah, this should probably be split, have a package for the edid generator, and another component to create the edid binaries.

I'm not sure it that part should be a NixOS module, it feels more like a library function, that might also make sense to use independent of an individual NixOS instantiation.

Would you mind opening a PR?
