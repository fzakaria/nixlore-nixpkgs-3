From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installed terminfo does not load correctly when logging in to a zsh user over ssh
Date: Mon, 31 Oct 2016 20:23:55 +0000
Message-ID: <19785.c257409898@nixpkgs.nixlore.dev>
In-Reply-To: <19785@nixpkgs.nixlore.dev>
References: <19785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19785#issuecomment-257409898
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Probably the issue is unrelated to **ssh**. I use **zsh** as my default shell and I get the same error (although for different terminal) when I run `su - $(whoami)`.
