From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitAndTools.git-annex: wrap binary on not-Linux to use Nixpkgs' coreutils
Date: Mon, 04 Feb 2019 07:33:17 +0000
Message-ID: <53480.c460154069@nixpkgs.nixlore.dev>
In-Reply-To: <53480@nixpkgs.nixlore.dev>
References: <53480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53480#issuecomment-460154069
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be a good idea in general to have `coreutils` in `$PATH` before the default utilities? I reckon there's more than one program in Nix that would be confused by seeing one toolset at configuration-time and another toolset at runtime.
