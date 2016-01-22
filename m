From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] remove PKG_CONFIG_PATH from profileRelativeEnvVars
Date: Fri, 22 Jan 2016 15:04:52 +0000
Message-ID: <9339.c173944066@nixpkgs.nixlore.dev>
In-Reply-To: <9339@nixpkgs.nixlore.dev>
References: <9339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9339#issuecomment-173944066
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got no strong opinion on this one, but IMO putting dev deps into `systemPackages` or installing via `nix-env` shouldn't be encouraged. It's not something we really support.
