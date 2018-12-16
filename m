From: "frlan" <frlan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geany: 1.33 -> 1.34
Date: Sun, 16 Dec 2018 19:32:43 +0000
Message-ID: <52356.c447669303@nixpkgs.nixlore.dev>
In-Reply-To: <52356@nixpkgs.nixlore.dev>
References: <52356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52356#issuecomment-447669303
X-GitHub-Login: frlan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why is geany still built with `gtk2`?

It's just working with both still. 1.34 is adding automatic detection whether to use Gtk2 or Gtk3 on compile time. We should def. add a Gtk3 way, too. But this is out of scope of this PR.
