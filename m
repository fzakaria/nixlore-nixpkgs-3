From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-prefetch-url cannot be called in buildPhase
Date: Fri, 06 Jul 2018 04:08:21 +0000
Message-ID: <43093.c402919959@nixpkgs.nixlore.dev>
In-Reply-To: <43093@nixpkgs.nixlore.dev>
References: <43093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43093#issuecomment-402919959
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, should we fix this by stopping `nix-prefetch-url` from running if a build is in the progress?
