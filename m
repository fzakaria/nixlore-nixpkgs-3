From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fishMinimal: drop in favour of `fish.minimal`
Date: Tue, 22 Dec 2026 14:12:57 +0000
Message-ID: <605871.c7954158098@nixpkgs.nixlore.dev>
In-Reply-To: <605871@nixpkgs.nixlore.dev>
References: <605871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605871#issuecomment-7954158098
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we’re dropping this, why have a passthru at all? It’s a single override to disable Python.
