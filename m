From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-*: Expose the version of GHC used
Date: Fri, 28 Sep 2018 20:03:50 +0000
Message-ID: <47487.c425550466@nixpkgs.nixlore.dev>
In-Reply-To: <47487@nixpkgs.nixlore.dev>
References: <47487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47487#issuecomment-425550466
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 if it's supposed to indicate the version of GHC that this GHCJS represents, I think it's a coincidence that this works right now. There's no fundamental reason GHCJS 8.4 can't be built with GHC 8.2, I think it's just some buggy things preventing that from working right now.
