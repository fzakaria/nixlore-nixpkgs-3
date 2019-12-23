From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] catfish: 1.4.10 -> 1.4.11
Date: Mon, 23 Dec 2019 10:56:41 +0000
Message-ID: <76183.c568441804@nixpkgs.nixlore.dev>
In-Reply-To: <76183@nixpkgs.nixlore.dev>
References: <76183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76183#issuecomment-568441804
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > Python3 https://git.xfce.org/apps/catfish/tree/setup.py#n1?
> > 
> > 
> > It works with Python2 for me.
> > Should `pythonPackages` be changed to `python3Packages`?
> 
> Yes, python2 depredations and all, we should default to python3Packages.

Changed to `python3Packages`.
