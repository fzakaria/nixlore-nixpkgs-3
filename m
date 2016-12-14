From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] use symlink to ensure cupsd.conf PATH always points to a valid store path
Date: Wed, 14 Dec 2016 11:42:24 +0000
Message-ID: <21137.c267013639@nixpkgs.nixlore.dev>
In-Reply-To: <21137@nixpkgs.nixlore.dev>
References: <21137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21137#issuecomment-267013639
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's just merge -- your patch is better than status quo anyway because currently one already can change CUPS configuration via a web page but it breaks a lot of things. This just makes it break less things.
