From: "khumba" <khumba@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Redshift needs gtk python package
Date: Thu, 15 Oct 2015 15:22:09 +0000
Message-ID: <10329.c148420260@nixpkgs.nixlore.dev>
In-Reply-To: <10329@nixpkgs.nixlore.dev>
References: <10329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10329#issuecomment-148420260
X-GitHub-Login: khumba
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"How priority between repositories is determined?"

That, I have no idea, sorry.  (Honestly I'm just using "-I nixpkgs=/n"
or "-f /n" with every command and ignoring my channel, yes I should
set this permanently :).  Perhaps it puts both package's contents in
NIX_PATH?  If it's smart I'd imagine that attribute name lookups that
fail in one check the other, and that it looks for highest versions in
both... </wild speculation>
