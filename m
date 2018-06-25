From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pygtkglext: init at 1.1.0
Date: Mon, 25 Jun 2018 09:49:56 +0000
Message-ID: <42555.c399895921@nixpkgs.nixlore.dev>
In-Reply-To: <42555@nixpkgs.nixlore.dev>
References: <42555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42555#issuecomment-399895921
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that our package still uses GTK 2, because it was auto-updated. It should be changed to Python 3 and Gtk 3 and then `xpraGtk3` package should be removed.
