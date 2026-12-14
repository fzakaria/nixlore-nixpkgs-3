From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iw4x-launcher: 1.1.6 -> 1.1.8
Date: Mon, 14 Dec 2026 12:20:42 +0000
Message-ID: <599227.c7698658827@nixpkgs.nixlore.dev>
In-Reply-To: <599227@nixpkgs.nixlore.dev>
References: <599227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599227#issuecomment-7698658827
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, this package had major changes, so I think it's completely reasonable to approach it the way Andrew did.

I didn't open a PR myself because it was a huge job, and I wasn't 100% satisfied with the result or confident I had tested it enough. Still, it's worth considering in the future since the package might get marked as insecure due to the bundled EOL dependencies, that's my biggest concern.
