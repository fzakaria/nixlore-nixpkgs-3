From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskell: Split boot libraries into individual outputs
Date: Mon, 07 Oct 2019 15:37:58 +0000
Message-ID: <43017.c539073400@nixpkgs.nixlore.dev>
In-Reply-To: <43017@nixpkgs.nixlore.dev>
References: <43017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43017#issuecomment-539073400
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got the vast majority of the multi-target work done, and the rest open PRs. That's meant I've been able to start shuffling the build system to ensure no regressions by construction, and also make building things separately more robust: https://gitlab.haskell.org/ghc/ghc/merge_requests/1897/diffs

The end is in sight!
