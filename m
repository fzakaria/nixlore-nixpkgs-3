From: "Guelakais" <Guelakais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] verus: init at 0.2026.12.06.d8ac11a
Date: Thu, 17 Dec 2026 18:04:29 +0000
Message-ID: <595697.r6396855007@nixpkgs.nixlore.dev>
In-Reply-To: <595697@nixpkgs.nixlore.dev>
References: <595697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595697#pullrequestreview-6396855007
X-GitHub-Login: Guelakais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217180429.ACg3AQJdjb9w9VRzoNFB0lJbZLjS8yao9pHLUUq86SE@z>

Changes requested.

It's simple. more Comments and enable checking. `doCheck = true;` is default for `buildRustPackages`. So, just delete the `doCheck` entry.
