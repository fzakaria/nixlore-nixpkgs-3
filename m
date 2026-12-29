From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3Packages.opentelemetry-*: 1.43.0/0.64b0 -> 1.46.2/0.66b2
Date: Tue, 29 Dec 2026 22:21:22 +0000
Message-ID: <585167.c8201780303@nixpkgs.nixlore.dev>
In-Reply-To: <585167@nixpkgs.nixlore.dev>
References: <585167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585167#issuecomment-8201780303
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK so the blocker here is Logfire.

The version packaged in `nixpkgs`, 4.41.0, will be broken by this update.

Updating logfire is currently pending, see https://github.com/NixOS/nixpkgs/pull/585287. The main blocker there is that upstream has started to bundle a closed source CLI into the "logfire" package.
