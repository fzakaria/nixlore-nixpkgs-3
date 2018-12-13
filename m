From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nautilus: Thumbnail generation fails
Date: Thu, 13 Dec 2018 04:09:49 +0000
Message-ID: <50494.c446836328@nixpkgs.nixlore.dev>
In-Reply-To: <50494@nixpkgs.nixlore.dev>
References: <50494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50494#issuecomment-446836328
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that patch may need to be applied directly to Nautilus too as it now seems to bundle that code? - https://gitlab.gnome.org/GNOME/nautilus/blob/master/src/gnome-desktop/gnome-desktop-thumbnail-script.c
