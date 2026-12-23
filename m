From: "fxzzi" <fxzzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] lact: 0.10.1 -> 0.10.2, modernize, cleanup
Date: Wed, 23 Dec 2026 23:39:39 +0000
Message-ID: <606584.c8013263652@nixpkgs.nixlore.dev>
In-Reply-To: <606584@nixpkgs.nixlore.dev>
References: <606584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606584#issuecomment-8013263652
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks, seems to build and function fine.

however, upstream made it so that the app only loads Adwaita (from what I can understand) in https://github.com/ilya-zlobintsev/LACT/commit/d11618abe13f121a1298f01575d6ce5c0c9ba3b1

on my system, I use papirus, and adwaita-icon-theme isn't installed. This caused these icons to be missing on the sidebar in LACT:

https://github.com/user-attachments/assets/4176d1fc-5e6a-4f3a-8889-16f31bbc56c5
