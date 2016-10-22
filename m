From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bind: binary collision / multiple outputs
Date: Sat, 22 Oct 2016 15:04:39 +0000
Message-ID: <19761.c255533511@nixpkgs.nixlore.dev>
In-Reply-To: <19761@nixpkgs.nixlore.dev>
References: <19761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19761#issuecomment-255533511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

1.11.4 still doesn't contain https://github.com/NixOS/nix/pull/815 :-( How could we have that as default in 16.09? I consider it quite an important feature for `nix-env` + multiple outputs. @edolstra: would you be against porting that PR to 1.11.5 and making that default in 16.09 and master?
