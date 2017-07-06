From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtcreator broken on nixos-unstable
Date: Thu, 06 Jul 2017 08:01:27 +0000
Message-ID: <27148.c313325249@nixpkgs.nixlore.dev>
In-Reply-To: <27148@nixpkgs.nixlore.dev>
References: <27148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27148#issuecomment-313325249
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've found that on nixos-17.03, qt5 has dynamic libraries (/nix/store/0ah3j5zvngvy46xp9r1xba9g0snm2l81-qt-5.6.2/lib/\*.so), while they are missing on nixos-unstable (no /nix/store/2avh0a9yjfr807b4lw677zjnqajhmjjp-qt-5.9.0/lib/\*.so)

Perhaps things broke with NixOS update of qt5.8 to qt5.9 [I remember it worked while unstable used qt5.8]
