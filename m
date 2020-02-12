From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/filesystems: ensure keys gid on /run/keys mountpoint
Date: Wed, 12 Feb 2020 17:09:08 +0000
Message-ID: <79248.c585311753@nixpkgs.nixlore.dev>
In-Reply-To: <79248@nixpkgs.nixlore.dev>
References: <79248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79248#issuecomment-585311753
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This now chown all files to be owned by root. This was not the case before.
