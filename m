From: "mpscholten" <mpscholten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-manpages fail to build
Date: Fri, 20 May 2016 15:51:20 +0000
Message-ID: <15580.c220644147@nixpkgs.nixlore.dev>
In-Reply-To: <15580@nixpkgs.nixlore.dev>
References: <15580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15580#issuecomment-220644147
X-GitHub-Login: mpscholten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just for documentation purpose: setting `services.nixosManual.enable = false` has worked. Now `nixos-version` is also showing 16.09.
