From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Wed, 02 Dec 2015 07:47:22 +0000
Message-ID: <11369.c161211012@nixpkgs.nixlore.dev>
In-Reply-To: <11369@nixpkgs.nixlore.dev>
References: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369#issuecomment-161211012
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought of using LD_LIBRARY_PATH, but kodi searches for .so files in specific paths before even trying to open them (notice the stat call in the strace above).
