From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Allow the use to pass extraBuildMk to append to mk/build.mk
Date: Sat, 15 Dec 2018 09:10:56 +0000
Message-ID: <51927.c447552420@nixpkgs.nixlore.dev>
In-Reply-To: <51927@nixpkgs.nixlore.dev>
References: <51927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51927#issuecomment-447552420
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The file gets overwritten in configurePhase ...

No, I don't think so. What I saw is that It get's written to in `preConfigure`.
