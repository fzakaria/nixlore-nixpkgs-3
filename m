From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGoModule: do not strip modSha256 from derivation
Date: Wed, 11 Mar 2020 22:03:50 +0000
Message-ID: <82027.c597900520@nixpkgs.nixlore.dev>
In-Reply-To: <82027@nixpkgs.nixlore.dev>
References: <82027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82027#issuecomment-597900520
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Originally I set it to `staging` since this rebuilt every Go package, but now that we're just adding it to `passthru` it has no recompilations; thanks for the review + feedback + cherry-picking to master!
