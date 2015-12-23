From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkgs.boost: 1.59 -> 1.60
Date: Wed, 23 Dec 2015 18:50:45 +0000
Message-ID: <11878.c166969250@nixpkgs.nixlore.dev>
In-Reply-To: <11878@nixpkgs.nixlore.dev>
References: <11878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11878#issuecomment-166969250
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At this point, I have `mariadb` and `libreoffice` broken by the boost update. The hydra job seemed to have issues with issues with python packages.

@peti will hydra build the derivations impacted by the boost updates at some point (or can we setup a jobset dedicated to that) ? I can track impacted packages town and launch systematic builds, but this will take me a significant amount of time (I do not have the computational power of the hydra build farm ^_^)
