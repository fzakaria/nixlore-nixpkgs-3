From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildbot: use python3Packages
Date: Thu, 30 Aug 2018 16:10:38 +0000
Message-ID: <45789.c417375773@nixpkgs.nixlore.dev>
In-Reply-To: <45789@nixpkgs.nixlore.dev>
References: <45789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45789#issuecomment-417375773
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we can make it configurable using the usual `package` option found in many modules.

Citing from https://github.com/NixOS/nixpkgs/issues/45782#issuecomment-417371669
> I think we should provide indeed provide pylint 1.9 as `python2Packages.pylint` until support ends. I also think we should move buildbot to `pythonPackages` as @FRidh suggested.
@lopsided98 Do you want to continue my work?
