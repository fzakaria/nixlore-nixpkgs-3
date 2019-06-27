From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Thu, 27 Jun 2019 08:56:21 +0000
Message-ID: <61981.c506258013@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-506258013
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agree. Also pending is removal of XDG_DATA_DIRS from opengl.nix which can be done because of #62869.
