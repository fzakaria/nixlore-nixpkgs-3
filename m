From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Upgrade Glibc to 2.18
Date: Mon, 02 Dec 2013 15:39:13 +0000
Message-ID: <1317.c29627477@nixpkgs.nixlore.dev>
In-Reply-To: <1317@nixpkgs.nixlore.dev>
References: <1317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1317#issuecomment-29627477
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's why I put it in a separate branch. (I think we should get rid of the whole "stdenv-updates" branch concept, because it tends to lead to a huge branch that takes forever to get merged.)

There are 6 new CVEs by the way (in 2.17 and 2.18): https://sourceware.org/git/?p=glibc.git;a=blob_plain;f=NEWS;hb=HEAD
