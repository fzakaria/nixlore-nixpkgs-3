From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] yle-dl: 2.31 -> 20190614
Date: Fri, 30 Aug 2019 14:14:58 +0000
Message-ID: <67656.c526617930@nixpkgs.nixlore.dev>
In-Reply-To: <67656@nixpkgs.nixlore.dev>
References: <67656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67656#issuecomment-526617930
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like endian-ness failures, since it's likely assumed-to-be-correct behavior, but fails; I'm not sure what to do but mark it as disabled for arm. Also, the project hasn't seen an update in 4 years, so I don't think opening a ticket to get arm support would be likely.
