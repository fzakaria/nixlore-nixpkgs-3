From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] users-groups module: add per-user packages
Date: Tue, 16 May 2017 20:20:59 +0000
Message-ID: <25712.r38501352@nixpkgs.nixlore.dev>
In-Reply-To: <25712@nixpkgs.nixlore.dev>
References: <25712@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25712#pullrequestreview-38501352
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~this probably could be probably also added to `environment.profiles` in `nixos/modules/programs/environment.nix`. Just extending PATH will not be sufficient for all kind of applications, for instances a theme also needs to be in XDG_DATA_DIRS (see `environment.profileRelativeEnvVars`)~~
