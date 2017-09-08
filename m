From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Desmume: fix gcc6
Date: Fri, 08 Sep 2017 02:28:17 +0000
Message-ID: <28667.c327982028@nixpkgs.nixlore.dev>
In-Reply-To: <28667@nixpkgs.nixlore.dev>
References: <28667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28667#issuecomment-327982028
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As I have written in TODO lines: it runs but with caveats. In my machine, only the binary `desmume-glade` runs nicely, the others just `SIGSEGV`. I think it is just a huge bug in the upstream code.

At least one (and only one) binary is usable, then I think we can add it.
