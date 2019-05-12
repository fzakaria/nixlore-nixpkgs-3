From: "kovidgoyal" <kovidgoyal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty wrapper does not work on MacOS
Date: Sun, 12 May 2019 07:18:27 +0000
Message-ID: <61231.c491571599@nixpkgs.nixlore.dev>
In-Reply-To: <61231@nixpkgs.nixlore.dev>
References: <61231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61231#issuecomment-491571599
X-GitHub-Login: kovidgoyal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you wish to use a symlink, use one that points to kitty-deref-symlink https://github.com/kovidgoyal/kitty/commit/bdeec612667f6976109247fe1750b10dda9c24c0
