From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Tue, 04 Dec 2018 12:05:15 +0000
Message-ID: <51444.c444077235@nixpkgs.nixlore.dev>
In-Reply-To: <51444@nixpkgs.nixlore.dev>
References: <51444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51444#issuecomment-444077235
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[valgrind is failing again](https://hydra.nixos.org/build/85398314/nixlog/1), so looks like #51107 didn't do it's job. I'm guessing the change never reaches `Makefile.in` as the tarball ships with it readymade.
