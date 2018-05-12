From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rPackages: fix binutils path on Darwin
Date: Sat, 12 May 2018 00:23:07 +0000
Message-ID: <40360.r119609528@nixpkgs.nixlore.dev>
In-Reply-To: <40360@nixpkgs.nixlore.dev>
References: <40360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40360#pullrequestreview-119609528
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'd just make them all `darwin.binutils`, because that was how it evaluated before. But the bottom two substitutions are fine.
