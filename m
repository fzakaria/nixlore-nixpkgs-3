From: "1000101" <1000101@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] blockbook: 0.3.2 -> 0.3.3
Date: Tue, 12 May 2020 13:58:45 +0000
Message-ID: <86957.c627363381@nixpkgs.nixlore.dev>
In-Reply-To: <86957@nixpkgs.nixlore.dev>
References: <86957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86957#issuecomment-627363381
X-GitHub-Login: 1000101
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've removed aarch64-linux from platforms since to run blockbook properly, you need at least 32GB RAM, so it's not really feasible on most ARM systems anyway.
