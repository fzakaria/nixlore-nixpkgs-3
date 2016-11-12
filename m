From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GDM 3.22: Cannot open virtual console 7 (Permission denied)
Date: Sat, 12 Nov 2016 11:30:00 +0000
Message-ID: <19985.c260116721@nixpkgs.nixlore.dev>
In-Reply-To: <19985@nixpkgs.nixlore.dev>
References: <19985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19985#issuecomment-260116721
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's still all the same problem as in the link. The default GDM mode (with wayland) needed some changes to Xserver arguments; that was implemented in a way that broke other display managers and got reverted. AFAIK noone has yet implemented a fix that would override those options for GDM only.
