From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mariadb-10.1.9 won't install because of conflicting mysql_config binaries
Date: Sat, 02 Jan 2016 11:27:31 +0000
Message-ID: <12072.c168381678@nixpkgs.nixlore.dev>
In-Reply-To: <12072@nixpkgs.nixlore.dev>
References: <12072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12072#issuecomment-168381678
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume that you don't need `mariadb.lib` in the user env and `mariadb.out` is enough, but that's rather a side step.
