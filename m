From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GSettings override requires Gnome 3, despite usecases including most/all Gtk DEs
Date: Fri, 29 Jun 2018 23:14:49 +0000
Message-ID: <42770.c401496159@nixpkgs.nixlore.dev>
In-Reply-To: <42770@nixpkgs.nixlore.dev>
References: <42770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42770#issuecomment-401496159
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense to me.

Eventually, we will want to create a module for creating a dconf database directly but for now, moving the option sounds good.
