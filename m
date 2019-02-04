From: "guibou" <guibou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc: use system `libffi`
Date: Mon, 04 Feb 2019 19:25:11 +0000
Message-ID: <55208.c460378022@nixpkgs.nixlore.dev>
In-Reply-To: <55208@nixpkgs.nixlore.dev>
References: <55208@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55208#issuecomment-460378022
X-GitHub-Login: guibou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti Naive question, and perhaps a bit late.

I upgraded `ghc-8.6.3` nix file, because that's the GHC currently used. Should we also upgrade others ghc? Especially `HEAD` version. How do I ensure that this fix will appear in the nix file for future ghc version?
