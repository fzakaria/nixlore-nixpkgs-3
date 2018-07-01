From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Darwin reproducible builds
Date: Sun, 01 Jul 2018 11:02:42 +0000
Message-ID: <21629.c401599531@nixpkgs.nixlore.dev>
In-Reply-To: <21629@nixpkgs.nixlore.dev>
References: <21629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21629#issuecomment-401599531
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found `-no_version_load_command`, which gets rid of the entire `LC_VERSION_MIN_MACOSX` section. That makes a trivial binary/dylib reproducable, but the offsets of hello are still inconsistent. 😞
