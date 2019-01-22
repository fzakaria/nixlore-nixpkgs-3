From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plex: allow access to hardware acceleration libraries
Date: Tue, 22 Jan 2019 14:33:38 +0000
Message-ID: <54279.c456420576@nixpkgs.nixlore.dev>
In-Reply-To: <54279@nixpkgs.nixlore.dev>
References: <54279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54279#issuecomment-456420576
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS indeed has `/run/opengl-driver/lib` on its `LD_LIBRARY_PATH`, which is what makes opengl tick, so it also makes sense to have it for a service that requires it. I'll merge this now, should work just fine :)
