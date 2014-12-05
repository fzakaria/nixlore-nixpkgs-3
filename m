From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] New Fontconfig NixOS module, with fontconfig-ultimate
Date: Fri, 05 Dec 2014 16:25:01 +0000
Message-ID: <5194.c65813647@nixpkgs.nixlore.dev>
In-Reply-To: <5194@nixpkgs.nixlore.dev>
References: <5194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5194#issuecomment-65813647
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyway, I aggree including both should be a safer choice, although maybe we should first find if (some our) DE tools truly use it, as you claim. I think I tried to find out for Xfce, but it seemed it uses some other mechanism (xsetting daemon to affect gtk2 stuff I guess).

On non-nixos the system `/etc/fonts/fonts.conf` is used (I wanted to hardcode our config, Eelco preferred this way).
