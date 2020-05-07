From: "aneeshusa" <aneeshusa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Decrease samba error log level
Date: Thu, 07 May 2020 00:05:48 +0000
Message-ID: <86275.c624954340@nixpkgs.nixlore.dev>
In-Reply-To: <86275@nixpkgs.nixlore.dev>
References: <86275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86275#issuecomment-624954340
X-GitHub-Login: aneeshusa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The patch seems OK at a glance but not sure we should carry this in nixpkgs - it sounds like samba works without this and this is just a quality of life fix? I would prefer to only have e.g. patches to make software work in the Nix/NixOS model and defer to upstream fixes and/or local patches otherwise.
