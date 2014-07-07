From: "aherrmann" <aherrmann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: Remove bash-ism in setup-hook.sh
Date: Mon, 07 Jul 2014 21:52:17 +0000
Message-ID: <3204.c48246191@nixpkgs.nixlore.dev>
In-Reply-To: <3204@nixpkgs.nixlore.dev>
References: <3204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3204#issuecomment-48246191
X-GitHub-Login: aherrmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Fair enough. However, I still think that it is misleading to put `/bin/sh` into the she-bang there. Especially since `/bin/bash` would work just as well. I posted [another pull-request](https://github.com/NixOS/nixpkgs/pull/3207) that would, imho, make things a little more obvious. It is, however, still unfortunate that it breaks in older bash versions present on some host systems.

Which version would you prefer, if any?
