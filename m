From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] julia: 0.3.9 -> 0.3.10
Date: Thu, 30 Jul 2015 22:35:04 +0000
Message-ID: <9007.c126510512@nixpkgs.nixlore.dev>
In-Reply-To: <9007@nixpkgs.nixlore.dev>
References: <9007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9007#issuecomment-126510512
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Yes, but bit-perfect results still depend on knowing details about the hardware implementation and choice of C library. In theory, it should work predictably, in practice it's a crapshoot.
