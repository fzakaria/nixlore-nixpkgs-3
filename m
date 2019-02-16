From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-control-center: point to gnome-session's libexecdir properly
Date: Sat, 16 Feb 2019 07:12:25 +0000
Message-ID: <55877.c464302983@nixpkgs.nixlore.dev>
In-Reply-To: <55877@nixpkgs.nixlore.dev>
References: <55877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55877#issuecomment-464302983
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For completeness, it is used in these places:

https://gitlab.gnome.org/GNOME/gnome-control-center/blob/1fed01f2cd95fbf21c4390fe5ea9326e217c0f96/panels/info/meson.build#L32
https://gitlab.gnome.org/GNOME/gnome-control-center/blob/1fed01f2cd95fbf21c4390fe5ea9326e217c0f96/panels/info/cc-info-overview-panel.c#L269
