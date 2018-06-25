From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Use a NixOS module for generating the gdk-pixbuf loaders cache.
Date: Mon, 25 Jun 2018 14:26:29 +0000
Message-ID: <42562.c399971091@nixpkgs.nixlore.dev>
In-Reply-To: <42562@nixpkgs.nixlore.dev>
References: <42562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42562#issuecomment-399971091
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have updated this according to comments from @jtojnar and tested on nixos-unstable. Note that if this is backported to 18.03, moduleDir will need to be added to gdk_pixbuf or hardcoded in the service like it used to be.
