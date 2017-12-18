From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch gobjectIntrospection to use GI_GIR_PATH
Date: Mon, 18 Dec 2017 03:48:37 +0000
Message-ID: <32790.c352319216@nixpkgs.nixlore.dev>
In-Reply-To: <32790@nixpkgs.nixlore.dev>
References: <32790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32790#issuecomment-352319216
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is probably the line that has to be patched: https://github.com/GNOME/gobject-introspection/blob/be06193bc9eceadf75f7f7bdf22986efe81b5861/girepository/girparser.c#L286

Definition: https://github.com/GNOME/glib/blob/0d49cd1b11b1bd0bae2671da9ddd83a6227eb947/glib/gutils.c#L1975
