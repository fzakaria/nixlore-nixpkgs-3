From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Handle "eager NixOS options" differently
Date: Thu, 30 Aug 2018 14:51:11 +0000
Message-ID: <24167.c417347701@nixpkgs.nixlore.dev>
In-Reply-To: <24167@nixpkgs.nixlore.dev>
References: <24167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24167#issuecomment-417347701
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see the point.  People have wondered e.g. when they set different nix build parallelism in `configuration.nix`, why the first switch doesn't "use" that option...  but I'm still not convinced that the complexity of this is worth it (at least not for me to start implementing it).
