From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lombok: init at 1.16.8
Date: Thu, 07 Apr 2016 21:16:20 +0000
Message-ID: <14518.c207091389@nixpkgs.nixlore.dev>
In-Reply-To: <14518@nixpkgs.nixlore.dev>
References: <14518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14518#issuecomment-207091389
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suggest that you add yourself as the maintainer for this package (see `lib/maintainers.nix`).

Building from source is preferred, only use pre-built binaries if building from source is infeasible (if that's the case here, then what you've done looks superficially OK to me; I trust you have tested that it not only builds but also works).
