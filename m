From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: Add ensureExtensions option to service setup
Date: Sun, 15 Dec 2019 12:22:20 +0000
Message-ID: <75688.c565804760@nixpkgs.nixlore.dev>
In-Reply-To: <75688@nixpkgs.nixlore.dev>
References: <75688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75688#issuecomment-565804760
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently there is some disagreement about how far down the `ensure*` path we want to go: https://github.com/NixOS/nixpkgs/pull/68353

There is also a PR which aims to implement this functionality in a more declarative way: https://github.com/NixOS/nixpkgs/pull/72365

It might be more efficient to close this PR and work together with other community members working on this topic. Your call.
