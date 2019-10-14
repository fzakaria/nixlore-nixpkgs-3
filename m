From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake can't find gdkconfig.h and glibconfig.h
Date: Mon, 14 Oct 2019 12:27:24 +0000
Message-ID: <71091.c541648025@nixpkgs.nixlore.dev>
In-Reply-To: <71091@nixpkgs.nixlore.dev>
References: <71091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71091#issuecomment-541648025
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even worse. There exists a habit to distribute package's own CMake modules within the sources. This is particularly popular for modules that don't (yet) exist in CMake. BTW, the same practice exists for GNU autotools as well.

I wasn't able to find anything that would suggest how to solve this particular problem in NixOS. I've found parts of the solution throughout Nixpkgs expressions and manuals. The purpose of this issue is to discuss best practices and at least document it.
