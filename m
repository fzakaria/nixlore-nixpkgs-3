From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Workaround to make `which` a run-time dependency
Date: Fri, 05 Apr 2019 09:08:04 +0000
Message-ID: <58989.r223168997@nixpkgs.nixlore.dev>
In-Reply-To: <58989@nixpkgs.nixlore.dev>
References: <58989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58989#pullrequestreview-223168997
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please try adding `WHICH=${which}/bin/which` into `configureFlagsArray` to make `R` bake the full path into its binary. That would be a much better solution.
