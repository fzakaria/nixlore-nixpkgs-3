From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/php: init new php module for command line usage
Date: Sat, 09 Feb 2019 19:50:56 +0000
Message-ID: <55460.c462074002@nixpkgs.nixlore.dev>
In-Reply-To: <55460@nixpkgs.nixlore.dev>
References: <55460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55460#issuecomment-462074002
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Recompiling php and all the extensions you use because you want to make a minor adjustment to your php.ini file doesn't sound fun.

Now you've got me interested... what benefit are you getting from recompiling php every time you need to change a runtime option?
