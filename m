From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier-one: crashing on master
Date: Thu, 26 May 2016 20:13:00 +0000
Message-ID: <15438.c221981151@nixpkgs.nixlore.dev>
In-Reply-To: <15438@nixpkgs.nixlore.dev>
References: <15438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15438#issuecomment-221981151
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like it's crashing in `LZ4_decompress_safe` consistently
