From: "andrewrk" <andrewrk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: after upgrading to XFCE 4.14, themes no longer have effect
Date: Tue, 17 Sep 2019 20:31:51 +0000
Message-ID: <68977.c532389647@nixpkgs.nixlore.dev>
In-Reply-To: <68977@nixpkgs.nixlore.dev>
References: <68977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68977#issuecomment-532389647
X-GitHub-Login: andrewrk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like this is due to these Xfce themes being gtk2 based. A workaround is to install `gnome-themes-standard`. This makes Adwaita themes available, which are gtk3 based, and therefore work with xfce's appearance GUI.
