From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] QtBitcoinTrader: 1.07.98 -> 1.08.02
Date: Thu, 13 Nov 2014 15:28:23 +0000
Message-ID: <4964.c62906890@nixpkgs.nixlore.dev>
In-Reply-To: <4964@nixpkgs.nixlore.dev>
References: <4964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4964#issuecomment-62906890
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the licence, switched to fetchFromGitHub. Upstream says it builds against qt5 so went with the qt = qt4 pattern in all-packages.

I was confused by the download, the off-github homepage was a little outdated, and the Linux download link pointed to github, so I went with that. Sourceforge is an enemy anyway.

Do you know if there is a convient way to verify the meta set?
