From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python2.7-python-otr-1.2.0: Test failure: ImportError: No module named zope.interface
Date: Wed, 18 Dec 2019 22:05:39 +0000
Message-ID: <74619.c567233564@nixpkgs.nixlore.dev>
In-Reply-To: <74619@nixpkgs.nixlore.dev>
References: <74619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74619#issuecomment-567233564
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's a compromise with trying to have all the packages up-to-date, and a package supporting all platforms, architectures, and toolchain versions.

unless someone is concerned about a package still being available (like @timokau and sage), then there's likely no one to ensure that a python2 package set will be available for a given package.
