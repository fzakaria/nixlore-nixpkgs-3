From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mariadb failing on darwin
Date: Thu, 11 Jun 2015 19:06:10 +0000
Message-ID: <8155.c111242065@nixpkgs.nixlore.dev>
In-Reply-To: <8155@nixpkgs.nixlore.dev>
References: <8155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8155#issuecomment-111242065
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gridaphobe I believe this is the cause of `/var/empty`: https://github.com/NixOS/nixpkgs/blob/03e4e3e92a25386ed559e3c4a70782c7f07fa355/pkgs/development/tools/build-managers/cmake/setup-hook.sh#L5
