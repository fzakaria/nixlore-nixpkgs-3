From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nss: update patch URL
Date: Tue, 14 Jan 2014 15:55:41 +0000
Message-ID: <1522.c32276768@nixpkgs.nixlore.dev>
In-Reply-To: <1522@nixpkgs.nixlore.dev>
References: <1522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1522#issuecomment-32276768
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The URLs _should_ be stable if you use a released version, but this patch is from sid. Actually, a surprising number of packages download the actual source from Debian mirrors, such as the multi-GB TeXLive collection. I can't imagine the Debian people would be happy about that if they knew. A quick grep reveals that one package even downloads an attachment from the Debian bug tracker. Yikes.

IMHO: copy this patch into the nixpkgs tree. I'll amend the pull request. Later, (I | the package maintainers) should find proper upstream sources for the other packages.
