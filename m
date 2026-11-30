From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] heroic-unwrapped: 2.22.4 -> 3.0.0-beta.3, add Darwin support
Date: Mon, 30 Nov 2026 13:12:40 +0000
Message-ID: <593389.c7279513928@nixpkgs.nixlore.dev>
In-Reply-To: <593389@nixpkgs.nixlore.dev>
References: <593389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593389#issuecomment-7279513928
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261130131240.wb_RO7eU6e6Je3f3DKLBHAnEi-2jNmSha9Ap89aLV2Y@z>

> The steam-integration will not use umu for launching, rather it drives to use the linux-runtimes from the installed steam on host/wine to run those, since the manifests already configure the runtime aswell as keeping online-features working, since umu disables those because of its own architectural limitations.

Thanks for the clarification. I'll continue testing to see if I notice any odd behavior.
