From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg package does not provide gpg program
Date: Sun, 08 Mar 2015 21:59:10 +0000
Message-ID: <6706.c77777131@nixpkgs.nixlore.dev>
In-Reply-To: <6706@nixpkgs.nixlore.dev>
References: <6706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6706#issuecomment-77777131
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like sticking a version number into a binary name is a very "un-nixy" thing to do, even if they do so by default. Can we just change it? It seems like an artifact of a world where all packages share the same namespace.
