From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages: add Sanic HTTP Server (and dependencies)
Date: Thu, 15 Aug 2019 17:28:01 +0000
Message-ID: <53144.c521725853@nixpkgs.nixlore.dev>
In-Reply-To: <53144@nixpkgs.nixlore.dev>
References: <53144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53144#issuecomment-521725853
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately not. Sanic has moved to supporting websockets 0.7.x, but the same problem has cropped up yet again: websockets is now on 0.8.x, making these packages mutually exclusive in the same way.

I'm closing this since I have little hope this will be rectified anytime soon.
