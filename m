From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Generalize notion of arch-dependent modules
Date: Fri, 23 Jun 2017 15:01:30 +0000
Message-ID: <26287.c310689331@nixpkgs.nixlore.dev>
In-Reply-To: <26287@nixpkgs.nixlore.dev>
References: <26287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26287#issuecomment-310689331
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A string wouldn't be much flexible.  It would be nice to support `.override` and similar stuff.  Perhaps a utility function `pkgs_multi.map (pkgs: pkgs.bash)`, returning a set indexable by system names, though I haven't given it any deep thought.
