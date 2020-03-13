From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Fri, 13 Mar 2020 10:22:34 +0000
Message-ID: <81626.c598651957@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-598651957
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, update from 35.92 to 36.0 went smoothly, up and running on my system now. 

I'd say the main issue I see remaining is a gjs installed test library in `out` linking to `gobject-introspection.dev`. The same library (`lib/gjs/libgimarshallingtests.so`) is also present in earlier versions, but doesn't link to any other dev outputs.
