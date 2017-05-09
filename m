From: "mguentner" <mguentner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ipfs service: Fix dataDir being ignored
Date: Tue, 09 May 2017 19:23:10 +0000
Message-ID: <25531.c300274522@nixpkgs.nixlore.dev>
In-Reply-To: <25531@nixpkgs.nixlore.dev>
References: <25531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25531#issuecomment-300274522
X-GitHub-Login: mguentner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That looks good to me, I am still not sure what to do with #21992. IMHO the IPFS_PATH should only be visible in the context of the daemon.
