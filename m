From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix services.xserver.extraLayouts under GNOME 3
Date: Sat, 28 Dec 2019 11:36:12 +0000
Message-ID: <76591.c569409067@nixpkgs.nixlore.dev>
In-Reply-To: <76591@nixpkgs.nixlore.dev>
References: <76591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76591#issuecomment-569409067
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will libgnomekbd need patching as well? Or is this patch sufficient for previews to work in control center?

The previews work. They do have the inesthetic question mark that was mentioned in an [upstream issue](https://gitlab.gnome.org/GNOME/libgnomekbd/issues/3) though. Wait, I could patch [libxklavier](https://gitlab.freedesktop.org/archived-projects/libxklavier/blob/master/libxklavier/xklavier_config_xkb.c) against that while we're at it.

EDIT: I'm looking into it. Also I thought I had hit "Comment" on this earlier but apparently didn't.

![Screenshot from 2019-12-28 09-58-49](https://user-images.githubusercontent.com/15657735/71542656-32def980-2969-11ea-84e8-bfa9c8813150.png)
