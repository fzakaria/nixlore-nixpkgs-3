From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: Don't set argv[0]
Date: Sun, 02 Oct 2016 03:43:37 +0000
Message-ID: <19140.c250951847@nixpkgs.nixlore.dev>
In-Reply-To: <19140@nixpkgs.nixlore.dev>
References: <19140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19140#issuecomment-250951847
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If mods is nonempty then any attempt at modifying the mods directory from ingame will inevitably crash. This patch is for the normal case, when it's Webley.
