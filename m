From: "angristan" <angristan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] spotify: 1.0.96.181.gf6bc1b6b-12 -> 1.1.5.153.gf614956d-16
Date: Tue, 30 Jul 2019 09:55:25 +0000
Message-ID: <57800.c516351429@nixpkgs.nixlore.dev>
In-Reply-To: <57800@nixpkgs.nixlore.dev>
References: <57800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57800#issuecomment-516351429
X-GitHub-Login: angristan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got it working by exporting `APULSE_PLAYBACK_DEVICE=plug:dmix` before running spotify.
