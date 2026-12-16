From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fastly: enable structuredAttrs
Date: Wed, 16 Dec 2026 19:55:26 +0000
Message-ID: <603366.c7783788148@nixpkgs.nixlore.dev>
In-Reply-To: <603366@nixpkgs.nixlore.dev>
References: <603366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603366#issuecomment-7783788148
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261216195526.ZK5fGu3CwoZLzh58NeOW-7m-oyx605Srk0U7AxkFXRo@z>

That used to be my position of choice until another committer asked me to move it away from there, but I guess you can't make everyone happy. Anyway, I pushed a new version.
Note that they are going away for go packages anyway after https://github.com/NixOS/nixpkgs/pull/580477 lands (in a followup PR).
