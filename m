From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mplayer: add (optionally) jack to NIX_LDFLAGS
Date: Fri, 20 Mar 2015 12:09:37 +0000
Message-ID: <6863.c83994581@nixpkgs.nixlore.dev>
In-Reply-To: <6863@nixpkgs.nixlore.dev>
References: <6863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6863#issuecomment-83994581
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The solution here is to remove that `--enable-jack`, then mplayer will automatically take the necessary info from pkg-config. Yes, it's a bad configure script.
