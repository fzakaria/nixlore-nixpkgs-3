From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nautilus/pcmanfm without DE can't use GVFS
Date: Sat, 13 Jan 2018 20:50:43 +0000
Message-ID: <29137.c357466324@nixpkgs.nixlore.dev>
In-Reply-To: <29137@nixpkgs.nixlore.dev>
References: <29137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29137#issuecomment-357466324
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose we should set `GIO_EXTRA_MODULES` by default for pcmanfm in a wrapper.
