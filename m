From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Spotify segfaults because of gdk-pixbuf
Date: Mon, 05 Aug 2019 15:09:16 +0000
Message-ID: <55048.c518274099@nixpkgs.nixlore.dev>
In-Reply-To: <55048@nixpkgs.nixlore.dev>
References: <55048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55048#issuecomment-518274099
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rileyinman Does unsetting `GDK_PIXBUF_MODULE_FILE` environment variable allow you to run Spotify?
