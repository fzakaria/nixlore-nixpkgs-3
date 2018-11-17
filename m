From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stress-ng: 0.06.14 -> 0.09.46
Date: Sat, 17 Nov 2018 19:40:30 +0000
Message-ID: <50506.c439642315@nixpkgs.nixlore.dev>
In-Reply-To: <50506@nixpkgs.nixlore.dev>
References: <50506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50506#issuecomment-439642315
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@c0bw3b `getentropy` was added in 10.12, we use a whitelist of symbols available from 10.10->10.14 to make sure binaries built on the latest version are compatible with older releases and the other way around.

With https://github.com/NixOS/nixpkgs/pull/47678 we'll probably drop support for <10.12 making it available, that should fix this issue.
