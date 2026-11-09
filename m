From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.45.2/0.66b2
Date: Mon, 09 Nov 2026 00:11:09 +0000
Message-ID: <585167.c6729131789@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-6729131789
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261109001109.5WBuqBqOGmjwjKfqVA0Jqw5BBl0CkxSovNx-doC13dU@z>

As of 679a2f8cd9f21e3aa6b937628593fcfc55e853a9 this has enough packages building that I can build Headroom with it, but it needs updating all remaining `opentelemetry-*` for updated dependencies, and verifying if the skipped tests are still necessary.
