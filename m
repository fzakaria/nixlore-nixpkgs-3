From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xfce4-panel searches wrong directories for plugins
Date: Tue, 17 Apr 2018 16:48:17 +0000
Message-ID: <39068.c382063728@nixpkgs.nixlore.dev>
In-Reply-To: <39068@nixpkgs.nixlore.dev>
References: <39068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39068#issuecomment-382063728
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it searches the `DATADIR` for desktop files: https://wiki.xfce.org/dev/howto/panel_plugins. If so, it would not need to search `LIBDIR` at all.
