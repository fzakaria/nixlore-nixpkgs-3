From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Set CONFIG_SHELL to stdenv.shell in default builder
Date: Fri, 28 Dec 2012 11:10:43 +0000
Message-ID: <233.c11729773@nixpkgs.nixlore.dev>
In-Reply-To: <233@nixpkgs.nixlore.dev>
References: <233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233#issuecomment-11729773
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

iirc, you try to bootstrap from nixpkgs master with armv5tel... it may be that there is some impurity I unnoticed; the 'stdenv' in nixpkgs master has been built by me only in NixOS. So I had no /usr, and only /bin/sh.
