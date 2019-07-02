From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/synapse-bt: init
Date: Tue, 02 Jul 2019 10:17:06 +0000
Message-ID: <63916.c507614147@nixpkgs.nixlore.dev>
In-Reply-To: <63916@nixpkgs.nixlore.dev>
References: <63916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63916#issuecomment-507614147
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I remember that now as I had tried doing that once. This would be an issue if users tried `mkDefault` or `mkForce` as well. I wonder what @Infinisil would suggest as the author of RFC 42, because I can't seem to remember what the resolution to this was.
