From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pybrain added to python packages
Date: Fri, 22 Apr 2016 08:02:32 +0000
Message-ID: <14854.c213312885@nixpkgs.nixlore.dev>
In-Reply-To: <14854@nixpkgs.nixlore.dev>
References: <14854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14854#issuecomment-213312885
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NikolaMandic @mbakke PyPI is indeed the preferred source for packages. 
Unfortunately no packages are made available via https://pypi.python.org/pypi/PyBrain/0.3.3

In that case using GitHub or another source is fine, but do please try to use archives/tarballs instead of repositories. You can find archives of the releases on this page
https://github.com/pybrain/pybrain/tags
and you need to use specifically this tarball
https://github.com/pybrain/pybrain/archive/0.3.3.tar.gz
