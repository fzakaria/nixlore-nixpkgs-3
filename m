From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.tracker: correct gdbus path
Date: Mon, 15 Apr 2019 18:53:18 +0000
Message-ID: <59627.c483373963@nixpkgs.nixlore.dev>
In-Reply-To: <59627@nixpkgs.nixlore.dev>
References: <59627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59627#issuecomment-483373963
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe we might want to substitute `gdbus = "${glib.bin}/bin/gdbus"` to make the context fixed and obvious.
