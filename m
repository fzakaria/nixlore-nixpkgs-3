From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] GHCJS darwin fixes
Date: Tue, 29 May 2018 21:38:19 +0000
Message-ID: <41120.c392954332@nixpkgs.nixlore.dev>
In-Reply-To: <41120@nixpkgs.nixlore.dev>
References: <41120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41120#issuecomment-392954332
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GHC 8.0.2 is fixed on master but we still have timeouts/failing dependencies on ofborg. I see no point in delaying this rather small change, so let's merge it anyway and see how things work out on Hydra.
