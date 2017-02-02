From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbus: don't search for units in current-system
Date: Thu, 02 Feb 2017 20:03:15 +0000
Message-ID: <22354.c277067034@nixpkgs.nixlore.dev>
In-Reply-To: <22354@nixpkgs.nixlore.dev>
References: <22354@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22354#issuecomment-277067034
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the same; the dependency isn't created now.  Still, I wonder if some code in nixpkgs is relying on `/run/current-system/sw/share` being searched for dbus units.
