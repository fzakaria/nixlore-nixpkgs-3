From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssb-patchwork: fix GTK file selection dialog
Date: Fri, 27 Mar 2020 18:03:09 +0000
Message-ID: <83410.c605170794@nixpkgs.nixlore.dev>
In-Reply-To: <83410@nixpkgs.nixlore.dev>
References: <83410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83410#issuecomment-605170794
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This uses a `buildFHSUserEnv` under the hood - I'd expect things to just work out of the box inside one ot these, so wrapGappsHook or other custom wrapping shouldn't be necessary at all.
> 
> @jtojnar, @tilpner, could you take a look?

Gsettings-schemas are relocated in `share/gsettings-schemas/${name}/glib-2.0`, not the fhs location. I would obviously be very familiar with this :confused:
