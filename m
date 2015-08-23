From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plan9port: 20140306 -> git-2015-06-29
Date: Sun, 23 Aug 2015 18:08:25 +0000
Message-ID: <9410.c133888385@nixpkgs.nixlore.dev>
In-Reply-To: <9410@nixpkgs.nixlore.dev>
References: <9410@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9410#issuecomment-133888385
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wouldn't add "git" into the name, as that makes `nix-env` handle it as a differently named package, i.e. refusing to update and trying to install alongside the older version.
