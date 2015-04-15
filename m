From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix buildPythonPackage overriding.
Date: Wed, 15 Apr 2015 15:11:42 +0000
Message-ID: <7381.c93439923@nixpkgs.nixlore.dev>
In-Reply-To: <7381@nixpkgs.nixlore.dev>
References: <7381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7381#issuecomment-93439923
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You should be able to do both because of callPackage

On Wed, Apr 15, 2015 at 11:07 AM, teh notifications@github.com wrote:

> OK I think I misunderstood the intention here: you want to be able to
> override the _output_ of buildPythonPackage while I thought you wanted to
> be able to override the buildPythonPackage function itself (which is useful
> to e.g. add a different setuptools).
> 
> Sorry for the extra work!
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/7381#issuecomment-93437994.
