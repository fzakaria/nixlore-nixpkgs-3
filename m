From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.kubernetes: init at 5.0.0
Date: Mon, 26 Feb 2018 15:14:38 +0000
Message-ID: <35668.c368535540@nixpkgs.nixlore.dev>
In-Reply-To: <35668@nixpkgs.nixlore.dev>
References: <35668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35668#issuecomment-368535540
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this will just never be imported (https://github.com/websocket-client/websocket-client/blob/v0.47.0/websocket/_ssl_compat.py). I drop it now.

I also just realized that since I wrote it, a new version of websocket-client went out, I just updated it.
