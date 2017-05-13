From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] weechat: 1.7.1 -> 1.8
Date: Sat, 13 May 2017 13:56:39 +0000
Message-ID: <25757.c301250002@nixpkgs.nixlore.dev>
In-Reply-To: <25757@nixpkgs.nixlore.dev>
References: <25757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25757#issuecomment-301250002
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Those that were previously using the `buffers.pl` script to display a list of buffers will have to remove that script in `/script` as it's now a builtin feature.

I don't see any security critical fixes so not cherry-picing to `release-17.03` for now.
