From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GHC is missing a manpage
Date: Wed, 21 Nov 2018 20:01:46 +0000
Message-ID: <49627.c440792455@nixpkgs.nixlore.dev>
In-Reply-To: <49627@nixpkgs.nixlore.dev>
References: <49627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49627#issuecomment-440792455
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noting that GHC 8.2 does include a man page and that version has sphinx as a build dependency. The dependency is not included for GHC 8.4 and 8.6. I wasn't able to find anything in git history indicating whether sphinx being omitted from newer versions is intentional or not.
