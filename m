From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing 0.11.25 -> 0.12.2
Date: Mon, 23 Nov 2015 16:31:12 +0000
Message-ID: <10952.c158988077@nixpkgs.nixlore.dev>
In-Reply-To: <10952@nixpkgs.nixlore.dev>
References: <10952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10952#issuecomment-158988077
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Aha! They're using git subtree. It looks like this way they keep the versioning in sync. I guess we should be careful to not accidentally use incorrect versions here. Interestingly the relayserver also accesses the go dependency through the subtree. I think we should do the same.
