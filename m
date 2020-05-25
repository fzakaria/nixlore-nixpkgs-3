From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No input devices available
Date: Mon, 25 May 2020 13:32:30 +0000
Message-ID: <80960.c633574642@nixpkgs.nixlore.dev>
In-Reply-To: <80960@nixpkgs.nixlore.dev>
References: <80960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80960#issuecomment-633574642
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some more research and it's a very complex issue with many configurations. It looks like the 5.6.13 kernel that is currently latest should work with DMIC for most people, except those on Kaby Lake (8th gen Intel CPU).

@aanderse I think your system will have working audio out by switching your channel to unstable so you get the latest kernel.
