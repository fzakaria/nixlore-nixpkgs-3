From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firejail --help doesn't work
Date: Sat, 14 Jul 2018 05:32:51 +0000
Message-ID: <43487.c405000327@nixpkgs.nixlore.dev>
In-Reply-To: <43487@nixpkgs.nixlore.dev>
References: <43487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43487#issuecomment-405000327
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try to strace this to see where it is trying to create directory? On unstable this works.
