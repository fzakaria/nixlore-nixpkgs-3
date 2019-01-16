From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Just updated, display-manager crashes on boot
Date: Wed, 16 Jan 2019 23:39:53 +0000
Message-ID: <54088.c454986109@nixpkgs.nixlore.dev>
In-Reply-To: <54088@nixpkgs.nixlore.dev>
References: <54088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54088#issuecomment-454986109
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would suspect this has something to do with nvidia, that seems like a [common problem](https://gitlab.gnome.org/GNOME/gdm/issues?scope=all&utf8=%E2%9C%93&state=opened&search=nvidia). One thing to try is setting `services.xserver.displayManager.gdm.wayland = false`.
