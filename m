From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fish: Could not set up terminal
Date: Fri, 14 Sep 2018 19:42:43 +0000
Message-ID: <36146.c421464475@nixpkgs.nixlore.dev>
In-Reply-To: <36146@nixpkgs.nixlore.dev>
References: <36146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36146#issuecomment-421464475
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I remember now. By default, it looks in "${ncurses}/share/terminfo".
/etc/terminfo is useless on NixOS. Just there for easy inspection and misleading users ;-).
