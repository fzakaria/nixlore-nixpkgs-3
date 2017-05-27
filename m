From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wine: reorganize packages
Date: Sat, 27 May 2017 17:46:41 +0000
Message-ID: <26152.c304466655@nixpkgs.nixlore.dev>
In-Reply-To: <26152@nixpkgs.nixlore.dev>
References: <26152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26152#issuecomment-304466655
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Done -- I returned aliases for all old `wine` packages but now we don't build aliases on Hydra (which shouldn't affect any packages apart from `wine` ones).
