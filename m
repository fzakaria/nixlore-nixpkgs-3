From: "philandstuff" <philandstuff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome forces keyring ssh info into SSH_AUTH_SOCK
Date: Sat, 18 Jun 2016 13:51:33 +0000
Message-ID: <8356.c226943608@nixpkgs.nixlore.dev>
In-Reply-To: <8356@nixpkgs.nixlore.dev>
References: <8356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8356#issuecomment-226943608
X-GitHub-Login: philandstuff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Putting the lines into `.bashrc` feels a sticking plaster which will only affect `bash` environments rather than the whole session.  In particular, I won't be able to access the gpg-agent for ssh from within emacs, because it'll see the wrong environment variables.
