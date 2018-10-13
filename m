From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Glob093 doesnt exist
Date: Sat, 13 Oct 2018 20:19:18 +0000
Message-ID: <48275.c429572131@nixpkgs.nixlore.dev>
In-Reply-To: <48275@nixpkgs.nixlore.dev>
References: <48275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48275#issuecomment-429572131
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just remove the line completely, `Glob = super.Glob` is the same as not having it at all. And make sure for this to only be a single commit
