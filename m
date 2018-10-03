From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/61] Overhaul PostgreSQL packaging, native extensions, and NixOS support
Date: Wed, 03 Oct 2018 08:26:32 +0000
Message-ID: <38698.c426552931@nixpkgs.nixlore.dev>
In-Reply-To: <38698@nixpkgs.nixlore.dev>
References: <38698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38698#issuecomment-426552931
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I propose the following:
1. Solve merge conflicts and merge to master. I've tried this PR (however in LumiGuide fashion) and pg11 works great!
2. Don't backport to 18.09. This is contra Nixpkgs policy, too late.
