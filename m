From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] glusterfs: Glusterfs 3.12 and service cherry-picks
Date: Sat, 07 Oct 2017 10:31:55 +0000
Message-ID: <29952.c334925651@nixpkgs.nixlore.dev>
In-Reply-To: <29952@nixpkgs.nixlore.dev>
References: <29952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29952#issuecomment-334925651
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is that I don't use GlusterFS regularly nowadays, and I haven't used stable channels, hm, maybe not ever.

(Looking at the list of fixes… hm, a crash… a corruption if some combination of factors happens…) Maybe there are enough bugfixes for a bump, I dunno.

Looking at the file history, I would actually ask whether @nh2 wants to be added as the maintainer of both package and service.
