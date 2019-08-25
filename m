From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add Wayland Support
Date: Sun, 25 Aug 2019 18:27:49 +0000
Message-ID: <5071.c524653006@nixpkgs.nixlore.dev>
In-Reply-To: <5071@nixpkgs.nixlore.dev>
References: <5071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5071#issuecomment-524653006
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So far I have been totally unable to run firefox under wayland natively.

@NilsIrl Just remembered that I wanted to test this at some point (I'm not using Firefox by default).

While Firefox from the `firefox` package does indeed run with XWayland, the one from the `firefox-wayland` package does run natively under Wayland on my setup (I'm using Sway on nixos-unstable). Maybe it changed in the meantime?
