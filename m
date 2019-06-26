From: "ambrop72" <ambrop72@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: Don't set LD_LIBRARY_PATH for graphics drivers that don't need it.
Date: Wed, 26 Jun 2019 20:27:43 +0000
Message-ID: <61981.c506032194@nixpkgs.nixlore.dev>
In-Reply-To: <61981@nixpkgs.nixlore.dev>
References: <61981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61981#issuecomment-506032194
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will test this with Intel and AMD graphics very soon, however, we first need to merge #62870, or NVidia will break.
