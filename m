From: "binarin" <binarin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teensyduino: init at 1.31
Date: Thu, 01 Dec 2016 08:16:16 +0000
Message-ID: <20807.c264106417@nixpkgs.nixlore.dev>
In-Reply-To: <20807@nixpkgs.nixlore.dev>
References: <20807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20807#issuecomment-264106417
X-GitHub-Login: binarin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know what's the right solution. Maybe just show explicit error message on unsupported platforms, like https://github.com/NixOS/nixpkgs/blob/9c3eae488ef6f70da8b2fcf6d2f800bdba7d2d11/pkgs/applications/networking/browsers/opera/default.nix#L89
