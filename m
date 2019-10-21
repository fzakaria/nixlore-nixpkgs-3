From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [WIP]: NixOS: (Jack / Pro) Audio Infrastructure
Date: Mon, 21 Oct 2019 07:34:28 +0000
Message-ID: <71283.c544387647@nixpkgs.nixlore.dev>
In-Reply-To: <71283@nixpkgs.nixlore.dev>
References: <71283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71283#issuecomment-544387647
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MDeltaX do you have an idea how PipeWire will fit into your plan? It seems to be the solution media processing and it's currently being used for video capture on wayland (sway, KDE, Gnome) and will be available in desktops that move away from X11. It would be nice to use it as a foundation and put Jack/Pulse on top of it. But I'm not at all familiar with the whole Linux audio situation.
