From: "JorisE" <JorisE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sngrep: init at 1.4.6
Date: Mon, 08 Jul 2019 11:48:45 +0000
Message-ID: <62769.c509193309@nixpkgs.nixlore.dev>
In-Reply-To: <62769@nixpkgs.nixlore.dev>
References: <62769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62769#issuecomment-509193309
X-GitHub-Login: JorisE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One of these days I'll learn enough about `autoconf` and friends to hopefully know what I'm talking about. Until that day comes, though, I'll make a guess that `autoreconfHook` actually calls that for you.

Are you saying I should use autoreconfhook? I don't think, autoreconf runs the `bootstrap.sh` script. That means that it would currently work, but if upstream decides to add something to the `bootstrap.sh` script it may stop working.
