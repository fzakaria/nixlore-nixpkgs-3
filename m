From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libxnd and libndypes: init at 0.2.0dev3
Date: Mon, 27 Aug 2018 16:33:34 +0000
Message-ID: <44914.c416286009@nixpkgs.nixlore.dev>
In-Reply-To: <44914@nixpkgs.nixlore.dev>
References: <44914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44914#issuecomment-416286009
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason that it does not build on darwin is due to the weird structure of the cmake script. I had the override the `makeFlags` that the cmake script generates. Hopefully in the future it will be addressed by the devs. Otherwise it fully works on arm and x86_64.
