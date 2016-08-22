From: "RamKromberg" <RamKromberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] dejadup init:34.2.
Date: Mon, 22 Aug 2016 00:37:18 +0000
Message-ID: <17844.c241292764@nixpkgs.nixlore.dev>
In-Reply-To: <17844@nixpkgs.nixlore.dev>
References: <17844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17844#issuecomment-241292764
X-GitHub-Login: RamKromberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> why would one ember support for library like libsecret or gnome-keyring into a programming language?

One problem is that vala uses gobject's types and compiles to C so it's joined at the hip to glib among other things.

Specifically to the bindings, it was done partially for convenience since it started purely as a GNOME domain specific language. And partially because the guys at GNOME pushing vala couldn't get every project and library to maintain their bindings: https://wiki.gnome.org/Projects/Vala/UpstreamGuide

Anyhow, it doesn't really matter now that it all sorted out. So, good luck with the commit. :)

p.s. Again, don't forgot to add vala_0_32 or whatever (https://github.com/NixOS/nixpkgs/pull/17898) ...
