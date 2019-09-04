From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] doc: add GNOME
Date: Wed, 04 Sep 2019 03:31:03 +0000
Message-ID: <43150.r283360339@nixpkgs.nixlore.dev>
In-Reply-To: <43150@nixpkgs.nixlore.dev>
References: <43150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43150#pullrequestreview-283360339
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

##### General thoughts and notes while reading the sections

* `GTK Themes`
maybe not say it's no longer needed. I know for Pantheon their theme is needed or it's all broken, and they're still gtk apps.

* `Various plug-ins`
I think we have duplicated docs on gstreamer, this one https://github.com/NixOS/nixpkgs/blob/ac2eb3151df879602c58280d09e9c205fcff8534/doc/stdenv.xml#L2636 explaning the GST_PLUGIN_SYSTEM_PATH variable.

*  `Icons`
Does gtk require adwaita-icon-theme, at least as a fallback on the system?
If so, we could say to install it.

---

I had some thoughts on additions / clarifications, I think I'll push them tomorrow.
