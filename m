From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: byobu missing libnewt dependency
Date: Sat, 13 Aug 2016 10:29:03 +0000
Message-ID: <14443.c239614327@nixpkgs.nixlore.dev>
In-Reply-To: <14443@nixpkgs.nixlore.dev>
References: <14443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14443#issuecomment-239614327
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The default invokation of the Makefile of `newt` doesn't install the Python modules (`snack.py`) (https://git.fedorahosted.org/cgit/newt.git/tree/Makefile.in#n161).
