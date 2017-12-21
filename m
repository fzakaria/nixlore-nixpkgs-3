From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stop cursor blinking in gnome-terminal
Date: Thu, 21 Dec 2017 18:39:58 +0000
Message-ID: <32892.c353425526@nixpkgs.nixlore.dev>
In-Reply-To: <32892@nixpkgs.nixlore.dev>
References: <32892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32892#issuecomment-353425526
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gsettings` utility is a part of `glib.dev` but I do not think it should be enabled by default – most options can be changed in Terminal preferences, only the advanced ones require the tool. If user wants to tweak the hidden option, they can be expected to install `gsettings` utility or `dconf-editor` (graphical frontend for GSettings).
