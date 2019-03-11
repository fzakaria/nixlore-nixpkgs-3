From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: relax platform definition for smenu?
Date: Mon, 11 Mar 2019 18:13:46 +0000
Message-ID: <57410.c471658463@nixpkgs.nixlore.dev>
In-Reply-To: <57410@nixpkgs.nixlore.dev>
References: <57410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57410#issuecomment-471658463
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> smenu can be built on every system where a working terminfo development platform is available. This includes every Unix and Unix-like system I am aware of.

So perhaps should be just `platforms.unix`.
