From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildRustCrate: Replace hyphen with underscore in env variables
Date: Wed, 20 May 2020 10:10:35 +0000
Message-ID: <88054.r415186788@nixpkgs.nixlore.dev>
In-Reply-To: <88054@nixpkgs.nixlore.dev>
References: <88054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88054#pullrequestreview-415186788
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you! The change looks good. Do you mind adding a test for this edge case? It will prevent us from regressing on this issue with the next refactoring.
