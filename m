From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/47] Windows/OS X cross builds generalization and cleanup.
Date: Thu, 20 Mar 2014 14:22:11 +0000
Message-ID: <1928.c38172158@nixpkgs.nixlore.dev>
In-Reply-To: <1928@nixpkgs.nixlore.dev>
References: <1928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1928#issuecomment-38172158
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In case of MinGW it's mostly fixup and cleanup away from building with old MinGW(32) towards MinGW-w64 plus fixes of some packages.

For the Darwin part, it's a new cross-target based on XCode and cctools plus again fixes of some packages.

This PR contains the merge (c7bac81c66d6fe13c829c8e4a34b2961556397ce) of both of them, because quite a lot of these fixes and the crossbuild implementation share quite a lot in common, so I'm using this branch to clean them up and generalize the repetitious code.
