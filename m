From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.zope_schema fails to build on current master
Date: Wed, 30 Nov 2016 09:24:46 +0000
Message-ID: <20791.c263824061@nixpkgs.nixlore.dev>
In-Reply-To: <20791@nixpkgs.nixlore.dev>
References: <20791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20791#issuecomment-263824061
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc maintainer @cillianderoiste 
The module actually works, it just can't find the module during the `checkPhase`.
This is likely an issue for upstream, either setuptools, or zope.schema.
