From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Patch gobjectIntrospection to use GI_GIR_PATH
Date: Mon, 18 Dec 2017 03:40:00 +0000
Message-ID: <32790.c352318244@nixpkgs.nixlore.dev>
In-Reply-To: <32790@nixpkgs.nixlore.dev>
References: <32790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32790#issuecomment-352318244
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer more specific `GI_GIR_PATH` as suggested in the GUIX mailing list. It actually seems to be used by one project https://gitlab.gnome.org/chergert/rtfm/blob/1fb8b5e745425f060a94879288d5e0031469472d/plugins/gobject-introspection/rtfm-gir-provider.c#L268
