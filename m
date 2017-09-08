From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: diffoscope is broken
Date: Fri, 08 Sep 2017 06:41:47 +0000
Message-ID: <29037.c328013936@nixpkgs.nixlore.dev>
In-Reply-To: <29037@nixpkgs.nixlore.dev>
References: <29037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29037#issuecomment-328013936
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Yep, its due to the setuptools bump in a26ae76.~
Its due to to distutils-cfg in https://github.com/NixOS/nixpkgs/pull/29072/commits/b73e3bfafd42dbc9caca2eae918ce936c9471c23
for which I didn't test/rebuild all packages.
