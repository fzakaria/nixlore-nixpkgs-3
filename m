From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: add buildPythonPackage.overridePythonPackage method.
Date: Wed, 09 Aug 2017 14:25:35 +0000
Message-ID: <26155.c321271312@nixpkgs.nixlore.dev>
In-Reply-To: <26155@nixpkgs.nixlore.dev>
References: <26155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26155#issuecomment-321271312
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bennofs I thought it would be good not to shadow any of the current names. `overrideAttrs` can still be used, although you likely wouldn't want to. Because of that, indeed, we might as well use `overrideAttrs`. I would prefer some more feedback before using that name.
