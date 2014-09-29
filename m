From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Pulseaudio support for 32bit alsa app playback on 64bit linux.
Date: Mon, 29 Sep 2014 10:25:29 +0000
Message-ID: <4057.c57142202@nixpkgs.nixlore.dev>
In-Reply-To: <4057@nixpkgs.nixlore.dev>
References: <4057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4057#issuecomment-57142202
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Fuuzetsu Well, there is an unofficial "wine-pulse" patch; I used it for
very long on Arch because in some games (particularly, Age of Empires and
some visual novels) there was sound jitter without it. Haven't seen wine
without this patch for two years, though; maybe things have changed. I've
meant native Steam games, though -- they are mostly 32-bit.
