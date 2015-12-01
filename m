From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodiPlugins.pvr-hts: init at 2.1.18
Date: Tue, 01 Dec 2015 19:51:48 +0000
Message-ID: <11369.c161076641@nixpkgs.nixlore.dev>
In-Reply-To: <11369@nixpkgs.nixlore.dev>
References: <11369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11369#issuecomment-161076641
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine. If you want to wrap `lib` the same way as `share` then this is also ok, but then you of course need to test the other plugins after you've rebased on master.
