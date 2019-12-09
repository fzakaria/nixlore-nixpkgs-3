From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Get rid of gnome2 package set
Date: Mon, 09 Dec 2019 05:40:51 +0000
Message-ID: <39976.c563072597@nixpkgs.nixlore.dev>
In-Reply-To: <39976@nixpkgs.nixlore.dev>
References: <39976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39976#issuecomment-563072597
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cinnamon-common is actually just a rename of cinnamon (other distros, like ubuntu, seem to rename it as well), since it otherwise clashes with the name of the scope, which also is cinnamon

Resolved the other things on my branch: https://github.com/mkg20001/nixpkgs/tree/mkg-patch
