From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 15.09 branch wifi failure (regression)
Date: Thu, 11 Feb 2016 04:58:59 +0000
Message-ID: <12361.c182709112@nixpkgs.nixlore.dev>
In-Reply-To: <12361@nixpkgs.nixlore.dev>
References: <12361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/12361#issuecomment-182709112
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has to do with the kernel. Upgrading to 4.1 made it work again. There was some kernel change in 15.09 that caused this problem.
