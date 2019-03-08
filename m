From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.32
Date: Fri, 08 Mar 2019 19:53:55 +0000
Message-ID: <57027.c471055512@nixpkgs.nixlore.dev>
In-Reply-To: <57027@nixpkgs.nixlore.dev>
References: <57027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57027#issuecomment-471055512
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They should use libhandy from system. At least g-c-c does:

https://gitlab.gnome.org/GNOME/gnome-control-center/blob/db2cc12c707abb420f820dbddd56c7b603306d4f/meson.build#L99
