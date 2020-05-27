From: "CarlosMChica" <CarlosMChica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Variety is not working
Date: Wed, 27 May 2020 11:26:23 +0000
Message-ID: <82387.c634597877@nixpkgs.nixlore.dev>
In-Reply-To: <82387@nixpkgs.nixlore.dev>
References: <82387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82387#issuecomment-634597877
X-GitHub-Login: CarlosMChica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm running it in i3 and I get the following error when running `variety` in cli:

```
(.variety-wrapped:31522): Gtk-WARNING **: 12:26:40.815: Could not find the icon 'variety-indicator-ltr'. The 'hicolor' theme
was not found either, perhaps you need to install it.
You can get a copy from:
	http://icon-theme.freedesktop.org/releases

(.variety-wrapped:31522): Gtk-WARNING **: 12:26:41.531: Could not load image '../media/variety.svg': Couldn’t recognize the image file format for file “/nix/store/qak25yq7jx4lkzbx92i3fqpz6nk5f69v-variety-0.7.2-96-g3afe3ab/share/variety/ui/../media/variety.svg”

(.variety-wrapped:31522): GLib-GIO-ERROR **: 12:26:42.010: No GSettings schemas are installed on the system
```
