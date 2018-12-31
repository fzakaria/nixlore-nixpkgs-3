From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: suitesparse build failed on hydra (transiently)
Date: Mon, 31 Dec 2018 16:26:09 +0000
Message-ID: <52709.c450665075@nixpkgs.nixlore.dev>
In-Reply-To: <52709@nixpkgs.nixlore.dev>
References: <52709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52709#issuecomment-450665075
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect the builder is running out of memory, but I don't know how we would test that, or what to do about it.
