From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: fix geolocation feature
Date: Tue, 15 Nov 2016 18:15:02 +0000
Message-ID: <20425.c260720992@nixpkgs.nixlore.dev>
In-Reply-To: <20425@nixpkgs.nixlore.dev>
References: <20425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20425#issuecomment-260720992
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've already addressed an api-key problem in chromium: https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/browsers/chromium/common.nix#L162

I don't know if that's re-usable here or the geolocation API is separate.
