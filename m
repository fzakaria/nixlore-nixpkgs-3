From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Drop old ffmpegs
Date: Wed, 08 Feb 2017 13:55:17 +0000
Message-ID: <22372.c278334748@nixpkgs.nixlore.dev>
In-Reply-To: <22372@nixpkgs.nixlore.dev>
References: <22372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22372#issuecomment-278334748
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ffmpeg` isn't mentioned in the `deb` file of Spotify as a requirement, so I guess we don't need it either. I just 'rebuild' Spotify without and it seems to be working just fine.
