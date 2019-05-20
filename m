From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arandr: 0.1.9 -> 0.1.10
Date: Mon, 20 May 2019 08:16:41 +0000
Message-ID: <61216.c493884859@nixpkgs.nixlore.dev>
In-Reply-To: <61216@nixpkgs.nixlore.dev>
References: <61216@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61216#issuecomment-493884859
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Global installation of the icon set ([as described in that discussion](https://github.com/NixOS/nixpkgs/pull/43150#issuecomment-450060363)) fixes the missing icons.

However, the GTK dialog boxes do not work: trying to open a file (through the Layout → Open menu or through the keyboard shortcut) results in a pathetic crash:

> (arandr:28747): GLib-GIO-ERROR **: 08:12:27.103: No GSettings schemas are installed on the system
