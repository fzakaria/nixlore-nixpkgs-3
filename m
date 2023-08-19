From: "miniBill" <miniBill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qt plugin paths handling in nixpkgs causes problems, software picking wrong plugins
Date: Sat, 19 Aug 2023 11:37:00 +0000
Message-ID: <86369.c1684924234@nixpkgs.nixlore.dev>
In-Reply-To: <86369@nixpkgs.nixlore.dev>
References: <86369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86369#issuecomment-1684924234
X-GitHub-Login: miniBill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also breaks `nix-shell -p tiled` for me, and unsetting `QT_PLUGIN_PATH` makes it run.
