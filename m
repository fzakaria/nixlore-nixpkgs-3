From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghcjs-*: Expose the version of GHC used
Date: Fri, 28 Sep 2018 20:01:37 +0000
Message-ID: <47487.c425549910@nixpkgs.nixlore.dev>
In-Reply-To: <47487@nixpkgs.nixlore.dev>
References: <47487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47487#issuecomment-425549910
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 What's the purpose of this? Frankly I kinda wish `bootPkgs` weren't passed thru, since the boot GHC should be considered irrelevant to the GHCJS.
