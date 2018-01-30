From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python27Packages.faulthandler fails to build
Date: Tue, 30 Jan 2018 12:38:12 +0000
Message-ID: <34415.c361581047@nixpkgs.nixlore.dev>
In-Reply-To: <34415@nixpkgs.nixlore.dev>
References: <34415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34415#issuecomment-361581047
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is an upstream issue. See similar issue https://github.com/vstinner/faulthandler/issues/32.
Best write them that they should also accept `python2.7`, `python3.6`, etc.
Then you can open a PR here that adds a patch to the derivation.
