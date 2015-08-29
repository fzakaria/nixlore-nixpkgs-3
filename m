From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: embed path to mesa (libGL) in Qt mkspecs file
Date: Sat, 29 Aug 2015 19:30:15 +0000
Message-ID: <9524.c136028016@nixpkgs.nixlore.dev>
In-Reply-To: <9524@nixpkgs.nixlore.dev>
References: <9524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9524#issuecomment-136028016
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we apply this, will it still use libGL from `/run/opengl-driver/lib` during runtime?

BTW, I believe we need to make `substituteInPlace` fail when no substitution happens.
