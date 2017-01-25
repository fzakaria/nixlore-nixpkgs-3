From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Nikola CMS: init at 7.8.3
Date: Wed, 25 Jan 2017 22:28:15 +0000
Message-ID: <22147.c275253170@nixpkgs.nixlore.dev>
In-Reply-To: <22147@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147#issuecomment-275253170
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you move the dependencies to seperate files in `pkgs/development/python-modules/` and just call them from `python-packages.nix`. This will eventually happen with all the dependencies, the file is simply getting to large and this will make it easier to handle (git log, merge conflicts, etc.)
