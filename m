From: "tazjin" <tazjin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] DataDog Agent v6
Date: Thu, 09 Aug 2018 15:09:35 +0000
Message-ID: <40399.c411791753@nixpkgs.nixlore.dev>
In-Reply-To: <40399@nixpkgs.nixlore.dev>
References: <40399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40399#issuecomment-411791753
X-GitHub-Login: tazjin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am force-pushing over the current tip (`e9b06d0efcffff97a8427137451d5b814f05f183`) on `rvl/datadog-agent` with a rebase, logging fixes, the change @coretemp pointed out, the `makePrefix` thing and my changes.

The configuration is tested on a few machines with both custom check config and extra integrations. From my side this should be done, but I haven't explicitly tested whether this is affected by #44362 - maybe @coretemp can do that, or maybe we can look at it later.
