From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lollypop: wrap search provider
Date: Sun, 22 Jul 2018 13:10:54 +0000
Message-ID: <43742.c406865595@nixpkgs.nixlore.dev>
In-Reply-To: <43742@nixpkgs.nixlore.dev>
References: <43742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43742#issuecomment-406865595
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe using `python.pkgs.buildPythonApplication` would be better, see https://github.com/NixOS/nixpkgs/blob/15ce516b5cb9c0f64eb09f281b0d6c8a7fa24f96/pkgs/desktops/gnome-3/apps/gnome-music/default.nix
