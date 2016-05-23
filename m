From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fglrx compatible Xorg
Date: Mon, 23 May 2016 08:19:24 +0000
Message-ID: <15583.c220915757@nixpkgs.nixlore.dev>
In-Reply-To: <15583@nixpkgs.nixlore.dev>
References: <15583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15583#issuecomment-220915757
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd go with this instead: https://github.com/NixOS/nixpkgs/compare/master...vcunat:p/fglrxCompat. I tested evaluation works as expected and new server builds. I'll merge after running the server for a while. I've got no HW compatible with `ati_unfree` (my R600-gen isn't accepted anymore), but there should be no build-time or run-time changes there...
