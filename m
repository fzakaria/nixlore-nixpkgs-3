From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some programs ignoring my gtk theme
Date: Mon, 13 Apr 2020 18:10:02 +0000
Message-ID: <85135.c613020758@nixpkgs.nixlore.dev>
In-Reply-To: <85135@nixpkgs.nixlore.dev>
References: <85135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85135#issuecomment-613020758
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What desktop system/compositor/window manager are you using? GTK-3.0 is known to ignore settings in the configuration ini file on wayland managers and will instead look for a dconf database.
