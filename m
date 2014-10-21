From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME 3.14 requires new fontconfig
Date: Tue, 21 Oct 2014 18:23:46 +0000
Message-ID: <4232.c59973851@nixpkgs.nixlore.dev>
In-Reply-To: <4232@nixpkgs.nixlore.dev>
References: <4232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4232#issuecomment-59973851
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman: I'm planning to push several rebuild updates to staging, so it's better tested. (I'm running on those myself, only the commits need a little cleanup.) I did major updates of glib, cairo, and pango, but waited with gtk3 bump (and close dependencies) to sync them with gnome-3.14 switch. Is that right?
