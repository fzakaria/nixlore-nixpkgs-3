From: "mjhoy" <mjhoy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: build fails for apple core services framework
Date: Sun, 26 Jul 2015 14:24:11 +0000
Message-ID: <9002.c124996908@nixpkgs.nixlore.dev>
In-Reply-To: <9002@nixpkgs.nixlore.dev>
References: <9002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9002#issuecomment-124996908
X-GitHub-Login: mjhoy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah! It looks like I needed to install the (latest?) apple command line tools -- which I thought I had done, but perhaps it was an earlier version? It's working now.
