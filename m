From: "Mathnerd314" <Mathnerd314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdouros fonts: fix changed sha256 hashes
Date: Mon, 21 Dec 2015 19:45:36 +0000
Message-ID: <11847.c166401057@nixpkgs.nixlore.dev>
In-Reply-To: <11847@nixpkgs.nixlore.dev>
References: <11847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11847#issuecomment-166401057
X-GitHub-Login: Mathnerd314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. This is why I think hashes should be computed/stored by Hydra; updating them manually is too much work. Although Aegean has actually been bumped to 8.01.
