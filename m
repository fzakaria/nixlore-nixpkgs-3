From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.dash-to-panel: 19 -> 23
Date: Mon, 02 Sep 2019 22:28:51 +0000
Message-ID: <67967.c527252146@nixpkgs.nixlore.dev>
In-Reply-To: <67967@nixpkgs.nixlore.dev>
References: <67967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67967#issuecomment-527252146
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, the extensions are always pain to test since I cannot just run an executable from `/nix/store` like with most applications – I need to install them, enable them and restart GNOME Shell to make sure they work. For that reason, I update the extensions I do not use only twice a year when new GNOME is released.

The changes look okay:
* https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v20
* https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v21
* https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v22
* https://github.com/home-sweet-gnome/dash-to-panel/releases/tag/v23
