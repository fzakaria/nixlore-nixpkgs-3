From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GTK3 apps have no widget themes
Date: Tue, 02 Dec 2014 17:57:36 +0000
Message-ID: <5053.c65274027@nixpkgs.nixlore.dev>
In-Reply-To: <5053@nixpkgs.nixlore.dev>
References: <5053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5053#issuecomment-65274027
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What about adding some standard `GTK_DATA_PREFIX` paths for the upcoming release? (presumably `~/.nix-profile/...` and `/run/current-system/sw/...`) Just defining the vars somewhere should be relatively safe and easy, right? (But I have no idea about potential theming issues, e.g. what we have on mixing 3.12 and 3.14.)
