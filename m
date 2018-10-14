From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: Use 8.2.2 binary for boot, no parallel builds on aarch64.
Date: Sun, 14 Oct 2018 19:41:48 +0000
Message-ID: <45313.c429655922@nixpkgs.nixlore.dev>
In-Reply-To: <45313@nixpkgs.nixlore.dev>
References: <45313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45313#issuecomment-429655922
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TravisWhitaker can you rebase just your last commit onto master or haskell-updates? Also, we should leave the aarch64 parallel building issue to #44482 and ignore it in this PR.
