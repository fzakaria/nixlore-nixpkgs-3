From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniflux: 2.3.6 -> 2.3.7
Date: Fri, 25 Dec 2026 20:48:17 +0000
Message-ID: <606975.r6510278266@nixpkgs.nixlore.dev>
In-Reply-To: <606975@nixpkgs.nixlore.dev>
References: <606975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606975#pullrequestreview-6510278266
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Our systemd service hardening is still overall better than the upstream unit even after the changes made in https://github.com/miniflux/v2/pull/4747, so I think we are good as is. Thanks!

Will handle the backports.

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
