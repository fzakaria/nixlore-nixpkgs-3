From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rename StartLimitInterval to StartLimitIntervalSec for all systemd services
Date: Thu, 30 Aug 2018 15:15:05 +0000
Message-ID: <45785.c417356537@nixpkgs.nixlore.dev>
In-Reply-To: <45785@nixpkgs.nixlore.dev>
References: <45785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45785#issuecomment-417356537
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, I didn't notice the alias (it's not in their docs).  Systemd generally ignores unknown options (silently IIRC) &ndash; that's what I meant and dislike.
