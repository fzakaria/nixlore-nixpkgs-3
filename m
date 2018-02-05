From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Emacs as a service: set EDITOR in tty and set VISUAL
Date: Mon, 05 Feb 2018 09:44:46 +0000
Message-ID: <34467.c363031755@nixpkgs.nixlore.dev>
In-Reply-To: <34467@nixpkgs.nixlore.dev>
References: <34467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34467#issuecomment-363031755
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue with the vt; it was indeed in my zsh config.
I didn't think to look there, since it was working in X11.
Sorry for the noise.

> Also, by default, things should work without needing to set the VISUAL variable.

This request came about after some discussion in the #ranger IRC channel.
Maybe @toonn or @Vifon could comment on that?
