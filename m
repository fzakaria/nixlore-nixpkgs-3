From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: Improve import handling
Date: Tue, 19 Jun 2018 22:59:19 +0000
Message-ID: <42269.c398572115@nixpkgs.nixlore.dev>
In-Reply-To: <42269@nixpkgs.nixlore.dev>
References: <42269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42269#issuecomment-398572115
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Got it. It's obvious in retrospect; I'd replaced the carefully copied `zpool` binary with a direct reference to the zpool package. That bloat never had anything to do with awk at all.

*Now* it's good.
