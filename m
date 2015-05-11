From: "codyopel" <codyopel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mkvtoolnix: 7.8.0 -> 7.9.0
Date: Mon, 11 May 2015 10:26:24 +0000
Message-ID: <7801.c100859798@nixpkgs.nixlore.dev>
In-Reply-To: <7801@nixpkgs.nixlore.dev>
References: <7801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7801#issuecomment-100859798
X-GitHub-Login: codyopel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@k0ral 
OK, now it should work.  This way should allow you to enable one or the other or both now too.
@k0ral @Fuuzetsu 
Just to avoid confusion from anyone that uses to package in the meantime, I disabled the newer qt5 GUI until the next release when some issues with it can be resolved.  The current GUI I left titled as legacy so that it is easy to switch back to the QT interface once 8.0.0 is released and hopefully it will be usable at that point.
