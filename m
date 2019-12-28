From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wordpress: no option to add languages
Date: Sat, 28 Dec 2019 13:54:32 +0000
Message-ID: <75598.c569419305@nixpkgs.nixlore.dev>
In-Reply-To: <75598@nixpkgs.nixlore.dev>
References: <75598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75598#issuecomment-569419305
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LarsBoeckel try adding a `mkdir -p $out/share/wordpress/wp-content/languages` in there. That got me one step closer. I was able to have new languages show up in the options (kinda), but selecting them did nothing... Any ideas?
