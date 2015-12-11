From: "hrdinka" <hrdinka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Extract the names of the authors from the git log
Date: Fri, 11 Dec 2015 17:33:58 +0000
Message-ID: <11557.c163998691@nixpkgs.nixlore.dev>
In-Reply-To: <11557@nixpkgs.nixlore.dev>
References: <11557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11557#issuecomment-163998691
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess the simplest solution would be:
-  "Copyright (c) 2003-2015 Eelco Dolstra and the NixOS and nixpkgs authors (see AUTHORS file)" 
- add an `AUTHORS` file inited with the current contributors from git
- add a bot to inform new contributors to add themselves to the list

Would this be "good enough" @silverhook ?
