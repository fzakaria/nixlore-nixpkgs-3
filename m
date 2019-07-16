From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add network-manager to minimal installation
Date: Tue, 16 Jul 2019 06:57:43 +0000
Message-ID: <64700.c511691414@nixpkgs.nixlore.dev>
In-Reply-To: <64700@nixpkgs.nixlore.dev>
References: <64700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64700#issuecomment-511691414
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

network-manager is not suitable for the minimal image, because it's a lot bigger and more complex, increasing the size of the image by >50M. You can use the graphical installer image if you want network-manager (and it doesn't start the graphical desktop automatically, so that won't be a problem if e.g. you have graphics issues with X).
