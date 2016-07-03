From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkLibs: remove by inlining into gnome2
Date: Sun, 03 Jul 2016 05:41:53 +0000
Message-ID: <16665.c230136847@nixpkgs.nixlore.dev>
In-Reply-To: <16665@nixpkgs.nixlore.dev>
References: <16665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16665#issuecomment-230136847
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's most likely because the PR injects `gtk2` attribute whereas `gtkLibs` injected `gtk`.
