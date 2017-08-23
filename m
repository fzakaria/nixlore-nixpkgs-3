From: "m0rphism" <m0rphism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Agda unable to compile base library
Date: Wed, 23 Aug 2017 09:29:38 +0000
Message-ID: <28466.c324274647@nixpkgs.nixlore.dev>
In-Reply-To: <28466@nixpkgs.nixlore.dev>
References: <28466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28466#issuecomment-324274647
X-GitHub-Login: m0rphism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're welcome!

For the standard library I've used the same workaround, i.e. installing `pinned.AgdaStdlib`, and made sure emacs runs the Agda executable with `--include-dir=/home/user/.nix-profile/share/agda` as described in the last section of [this wiki article](http://wiki.portal.chalmers.se/agda/pmwiki.php?n=Libraries.StandardLibrary).
