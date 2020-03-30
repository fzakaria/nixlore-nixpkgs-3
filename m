From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Zotero cannot open file chooser dialog
Date: Mon, 30 Mar 2020 17:47:39 +0000
Message-ID: <83699.c606145258@nixpkgs.nixlore.dev>
In-Reply-To: <83699@nixpkgs.nixlore.dev>
References: <83699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83699#issuecomment-606145258
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickHu See https://nixos.org/nixpkgs/manual/#sec-language-gnome and the first item in https://nixos.org/nixpkgs/manual/#ssec-gnome-common-issues. GLib has a setup hook for gsettings-schemas that wrapGAppsHook needs
