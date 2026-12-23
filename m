From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] linux/kernel: port make config driver to Python, multiple fixes
Date: Wed, 23 Dec 2026 11:31:36 +0000
Message-ID: <605757.c7990893046@nixpkgs.nixlore.dev>
In-Reply-To: <605757@nixpkgs.nixlore.dev>
References: <605757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605757#issuecomment-7990893046
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I concur with what @RaitoBezarius says. Also, maintaining downstream patches to shell out to python again is not exactly a better-to-maintain approach.

Generally, for a change of this scope, the design and intended behavior need discussion upfront. That hasn't happened here, and the current PR contains too many behavioral changes and potential regressions to be reviewed and validated effectively as a single contribution.
