From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stable upstream branch?
Date: Fri, 14 Jul 2017 15:41:51 +0000
Message-ID: <27385.c315392667@nixpkgs.nixlore.dev>
In-Reply-To: <27385@nixpkgs.nixlore.dev>
References: <27385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27385#issuecomment-315392667
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lukego: `git merge-base` will in our case give the forking point, i.e. the last common ancestor of both stable and master.
