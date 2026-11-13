From: "attilaolah" <attilaolah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.logfire: 4.41.0 -> 6.3.0, rename to logfire-sdk, update consumers
Date: Fri, 13 Nov 2026 22:23:13 +0000
Message-ID: <585287.c6866395647@nixpkgs.nixlore.dev>
In-Reply-To: <585287@nixpkgs.nixlore.dev>
References: <585287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585287#issuecomment-6866395647
X-GitHub-Login: attilaolah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113222313.3bJpu_hMsBn0SHkq7oQNrCIA73apnhhLFKdekQdGTuE@z>

- `crewai` is missing an `aiosqlite` update; unrelated
- `garth` and its dependencies are already covered by #585408
- `openai-agents` is broken due to its `websockets` dependency; unrelated
- `torchrl` tests are timing out, maybe I could retry them in isolation
