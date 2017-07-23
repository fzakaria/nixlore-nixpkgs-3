From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Use more Vulnix dependencies from pythonPackages
Date: Sun, 23 Jul 2017 09:47:15 +0000
Message-ID: <27556.c317241289@nixpkgs.nixlore.dev>
In-Reply-To: <27556@nixpkgs.nixlore.dev>
References: <27556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27556#issuecomment-317241289
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason that was not done in the first place, was just laziness. The package duplication also have problems. For instance if we apply fixes to `pythonPackages`, we also need to copy them to vulnix's packages too.
