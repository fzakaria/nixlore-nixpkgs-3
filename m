From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: calibre is broken
Date: Fri, 08 Jun 2018 02:26:56 +0000
Message-ID: <27944.c395626123@nixpkgs.nixlore.dev>
In-Reply-To: <27944@nixpkgs.nixlore.dev>
References: <27944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27944#issuecomment-395626123
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@shlevy Qt apps are a bit "special". 
You need to install them either to your system profile or your user profile and your user profile should preferably be from the same version of nixpkgs as your system profile.

@ttuegel knows more about this.
