From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zerotier-one: crashing on master
Date: Thu, 26 May 2016 18:59:33 +0000
Message-ID: <15438.c221963067@nixpkgs.nixlore.dev>
In-Reply-To: <15438@nixpkgs.nixlore.dev>
References: <15438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15438#issuecomment-221963067
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it doesn't crash when I enable the debug build with `export ZT_DEBUG=1`. Looks like maybe a compiler optimization is making things crash!? Will investigate this further.
