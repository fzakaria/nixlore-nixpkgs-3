From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial stab at making X11 a configurable dependency of intel-media-drivers
Date: Sun, 12 Jul 2020 13:51:46 +0000
Message-ID: <73277.c657224704@nixpkgs.nixlore.dev>
In-Reply-To: <73277@nixpkgs.nixlore.dev>
References: <73277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73277#issuecomment-657224704
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I _think_ nowadays the generic `packageOverrides` mechanism is preferred to `nixpkgs.config` for this purpose, though it's a bit more chatty and I'm not aware of this preference being written down anywhere.
