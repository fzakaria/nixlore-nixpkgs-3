From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mate: use upstream session
Date: Thu, 13 Feb 2020 22:39:40 +0000
Message-ID: <80066.c586007130@nixpkgs.nixlore.dev>
In-Reply-To: <80066@nixpkgs.nixlore.dev>
References: <80066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80066#issuecomment-586007130
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also noticed that the `XDG_CURRENT_DESKTOP` won't be right even with https://github.com/NixOS/nixpkgs/pull/79830. It's `MATE` in `mate.desktop`. So this would obviously fix that.

> Same caveat as the Xfce sessions.

:frowning: If only this was a `wayland-sessions`.
