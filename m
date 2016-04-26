From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't reproduce a Hydra build
Date: Tue, 26 Apr 2016 07:20:02 +0000
Message-ID: <14866.c214649678@nixpkgs.nixlore.dev>
In-Reply-To: <14866@nixpkgs.nixlore.dev>
References: <14866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14866#issuecomment-214649678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's unfortunate that even mistyped options just get silently ignored. I at least modified the PR template not to suggest passing that `--option`, as most use nix-daemon, I think.
