From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crc32c: enable strictDeps, enable structuredAttrs, modernize
Date: Wed, 23 Dec 2026 10:55:30 +0000
Message-ID: <603318.c7989840502@nixpkgs.nixlore.dev>
In-Reply-To: <603318@nixpkgs.nixlore.dev>
References: <603318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603318#issuecomment-7989840502
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FliegendeWurst Thanks for all the recent merges, it helps a lot! I expect that my migration PRs for individual packages will slow down soon, I've almost cleared the path to some (arbitrary) important packages with many dependencies, e.g. `ffmpeg` and `imagemagick` so that will help with Hydra caching.
