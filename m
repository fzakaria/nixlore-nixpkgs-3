From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Create NixTeX
Date: Wed, 09 Sep 2015 11:56:20 +0000
Message-ID: <287.c138887185@nixpkgs.nixlore.dev>
In-Reply-To: <287@nixpkgs.nixlore.dev>
References: <287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/287#issuecomment-138887185
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LuaTeX compiles fine for me now. The problem is described in [patchelf's readme](https://github.com/NixOS/patchelf).

`Argument list too long`: that won't be trivial. This is likely just passing the list of packages to buildEnv, and I _do_ deduplicate the list already. Well, people wanting _all_ can stick with the old packaging for now ;-)
