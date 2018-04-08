From: "endgame" <endgame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.blank-canvas: disable tests
Date: Sun, 08 Apr 2018 21:32:18 +0000
Message-ID: <38613.c379584267@nixpkgs.nixlore.dev>
In-Reply-To: <38613@nixpkgs.nixlore.dev>
References: <38613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38613#issuecomment-379584267
X-GitHub-Login: endgame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I knew there had to be some tweaks defined somewhere.

Note that this fails to build because of something broken in base-compat and base-compat-batteries, but that's broken on current master too. Cherry-picking 2d01bb7 onto release-18.03 does build successfully.
