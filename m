From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/31] Another batch of Python 2 removals
Date: Sun, 15 Dec 2019 14:01:39 +0000
Message-ID: <75668.c565812451@nixpkgs.nixlore.dev>
In-Reply-To: <75668@nixpkgs.nixlore.dev>
References: <75668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75668#issuecomment-565812451
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar The darwin stdenv (llvm, ninja, etc.) depends on python to bootstrap so switching to python3 for those requires a bit of fiddling with the stdenv stages. Perhaps the next llvm 7 -> 9 upgrade which I've started to look into would be a good opportunity to also tackle python3.
