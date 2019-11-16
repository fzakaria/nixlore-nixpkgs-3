From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CF: don't build swift-corefoundation anymore on Hydra
Date: Sat, 16 Nov 2019 17:33:42 +0000
Message-ID: <73501.c554657693@nixpkgs.nixlore.dev>
In-Reply-To: <73501@nixpkgs.nixlore.dev>
References: <73501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73501#issuecomment-554657693
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

CoreFoundation is part of the stdenv so this is kind of pointless. I'm not sure how to debug it further, almost seems like a compiler bug. The only workaround I can think of at the moment is retrying the build phase similar to my reproduction snippet, but that's pretty horrible 😕.
