From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.zope_schema fails to build on current master
Date: Thu, 15 Dec 2016 09:36:31 +0000
Message-ID: <20791.c267282451@nixpkgs.nixlore.dev>
In-Reply-To: <20791@nixpkgs.nixlore.dev>
References: <20791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20791#issuecomment-267282451
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is a setuptools issue as can be read in https://github.com/pypa/setuptools/issues/870. The issue hasn't been properly fixed yet.
