From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildbot broken by pylint upgrade
Date: Thu, 30 Aug 2018 15:58:15 +0000
Message-ID: <45782.c417371669@nixpkgs.nixlore.dev>
In-Reply-To: <45782@nixpkgs.nixlore.dev>
References: <45782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45782#issuecomment-417371669
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should provide indeed provide pylint 1.9 as `python2Packages.pylint` until support ends. I also think we should move buildbot to `pythonPackages` as @FRidh suggested.
@lopsided98 Do you want to continue my work?
