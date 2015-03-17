From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] graph-tool: enable drawing and openmp for algorithms
Date: Tue, 17 Mar 2015 10:14:06 +0000
Message-ID: <6839.c82257026@nixpkgs.nixlore.dev>
In-Reply-To: <6839@nixpkgs.nixlore.dev>
References: <6839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6839#issuecomment-82257026
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  replaced lots of arguments using with pkgs

Please don't do that. We want to pass lots of arguments, not `pkgs`.
