From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Mutter eglstreams
Date: Wed, 27 Nov 2019 05:27:30 +0000
Message-ID: <70295.c558935122@nixpkgs.nixlore.dev>
In-Reply-To: <70295@nixpkgs.nixlore.dev>
References: <70295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70295#issuecomment-558935122
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I haven’t figured out how to get firefox-wayland to use Wayland mode: even with MOZ_ENABLE_WAYLAND=1, about:support still reports “Window Protocol: x11”. But that might be due to upstream blacklists or something. I dunno.

I don't think the firefox package in nixpkgs supports wayland yet.
We may need to look at the work Fedora has done to have this integrated well.
