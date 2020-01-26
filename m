From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bibata-{,extra-}cursors: fix, faster, smaller; bump extra variant from git -> 0.3
Date: Sun, 26 Jan 2020 22:41:52 +0000
Message-ID: <77852.c578550945@nixpkgs.nixlore.dev>
In-Reply-To: <77852@nixpkgs.nixlore.dev>
References: <77852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77852#issuecomment-578550945
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The windows cursors weren't installed previously either, this just skips spending time generating them (since they aren't installed anyway).
