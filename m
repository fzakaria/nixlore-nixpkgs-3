From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] mpd: 0.20.23 -> 0.21.3
Date: Sun, 09 Dec 2018 23:08:10 +0000
Message-ID: <51766.c445580820@nixpkgs.nixlore.dev>
In-Reply-To: <51766@nixpkgs.nixlore.dev>
References: <51766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51766#issuecomment-445580820
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah it should be possible to use `overrideAttrs` to set mesonFlags and additional dependencies yourself. Also how did you test all these combination of flags do even work?
