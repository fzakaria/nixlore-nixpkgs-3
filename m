From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] itstool: fix double-shebang issue on macOS
Date: Tue, 17 Mar 2020 15:57:48 +0000
Message-ID: <74942.r376172804@nixpkgs.nixlore.dev>
In-Reply-To: <74942@nixpkgs.nixlore.dev>
References: <74942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74942#pullrequestreview-376172804
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

There is a better fix for this using `wrapPython`:

Please cherry-pick this commit instead: fa247de4d70015608f8f70a8192757da6595488f
