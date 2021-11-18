From: "dmayle" <dmayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kitty does not start more
Date: Thu, 18 Nov 2021 22:49:14 +0000
Message-ID: <80936.c973354457@nixpkgs.nixlore.dev>
In-Reply-To: <80936@nixpkgs.nixlore.dev>
References: <80936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80936#issuecomment-973354457
X-GitHub-Login: dmayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those of you who experience this issue on an OS other than NixOS (like @drbeefsupreme using debian, like me), the solution is to install nixGL ( https://github.com/guibou/nixGL ) and use the wrapper to launch kitty
