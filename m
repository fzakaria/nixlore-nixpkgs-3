From: "olejorgenb" <olejorgenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add matrix-python-sdk (pypi: matrix-client)
Date: Thu, 24 Aug 2017 18:17:42 +0000
Message-ID: <28538.c324715401@nixpkgs.nixlore.dev>
In-Reply-To: <28538@nixpkgs.nixlore.dev>
References: <28538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28538#issuecomment-324715401
X-GitHub-Login: olejorgenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I think things should be in order now. 

I mistakenly assumed that `pythonPackages` was assigned to the python2Packages or python3Packages depending on the version being evaluated. 

I used the pattern of explicitly doing this "dispatch" in the argument list to callPackage but not sure if that's encouraged or not?

If I understand correctly everything in `python-packages.nix` are available directly when using the custom `callPackage` there.
