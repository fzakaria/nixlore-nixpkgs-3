From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xfce: 4.10 -> 4.12
Date: Mon, 02 Mar 2015 20:06:25 +0000
Message-ID: <6610.c76803306@nixpkgs.nixlore.dev>
In-Reply-To: <6610@nixpkgs.nixlore.dev>
References: <6610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6610#issuecomment-76803306
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From reading the announcement and other reports, some apps do support gtk3 (e.g. task manager, parole, mousepad). For simplicity, we might try to stick to a gtk2-only solution.

I guess parole might be the only part that can no longer work with gtk2, so it could have a separately-built version of libxfce4ui or something like that...
