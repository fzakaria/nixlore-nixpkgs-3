From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python spyder: 2.3.7 -> 2.3.8
Date: Wed, 02 Dec 2015 16:08:04 +0000
Message-ID: <11389.c161347037@nixpkgs.nixlore.dev>
In-Reply-To: <11389@nixpkgs.nixlore.dev>
References: <11389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161347037
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Something in buildPythonPackage that asserts that (propagated) build inputs
(no need to go deeper) have the same ${python.pythonVersion} as
${python.pythonVersion}, with the latter being the python argument to the
current buildPythonPackage call.

On Wed, Dec 2, 2015 at 4:58 PM, Domen Kožar notifications@github.com
wrote:

> Exactly :) I just wonder how we can prevent a similar issue in future.
> Probably hard to do without some linting.
> 
> On Wed, 2 Dec 2015, 16:56 Frederik Rietdijk notifications@github.com
> wrote:
> 
> > That way it becomes available for all Python versions, which is what we
> > want anyhow.
> > 
> > —
> > Reply to this email directly or view it on GitHub
> > https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161343190.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/11389#issuecomment-161343701.
