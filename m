From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte-ng: don't run configure as part of autogen, since it runs w/o args
Date: Wed, 20 Dec 2017 20:41:34 +0000
Message-ID: <32910.c353176834@nixpkgs.nixlore.dev>
In-Reply-To: <32910@nixpkgs.nixlore.dev>
References: <32910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32910#issuecomment-353176834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's weird. Where `gtk-doc.make` does come from when not using `autoreconfHook`?
