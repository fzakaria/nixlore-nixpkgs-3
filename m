From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start FreeCAD on Debian
Date: Tue, 19 Nov 2019 19:11:42 +0000
Message-ID: <73725.c555663378@nixpkgs.nixlore.dev>
In-Reply-To: <73725@nixpkgs.nixlore.dev>
References: <73725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73725#issuecomment-555663378
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I trust `apt-cache policy`, I'm running `2.13.1-2`. I also tried to upgrade to `2.13.1-2+b1`, same problem. And for nixpkgs's version, I'm not sure if there is a better way (`nix-env -q` does not list fontconfig) but when looking into `/nix/store` suggest that the fontconfig version is `2.12.6`.
