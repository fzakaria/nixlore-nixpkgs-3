From: "gbaz" <gbaz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC fails because argument list created by nix is too long
Date: Tue, 14 Sep 2021 23:11:01 +0000
Message-ID: <41340.c919574615@nixpkgs.nixlore.dev>
In-Reply-To: <41340@nixpkgs.nixlore.dev>
References: <41340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41340#issuecomment-919574615
X-GitHub-Login: gbaz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe that Big Sur did _something_ to alleviate this issue, but I haven't tracked down particular documentation as to what. I can verify that packages we had failing to link before, started doing so properly once users upgraded to Big Sur.
