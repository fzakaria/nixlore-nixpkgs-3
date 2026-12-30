From: "rschulman" <rschulman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yoke: init at 0.24.0
Date: Wed, 30 Dec 2026 17:40:47 +0000
Message-ID: <577127.c8229343565@nixpkgs.nixlore.dev>
In-Reply-To: <577127@nixpkgs.nixlore.dev>
References: <577127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577127#issuecomment-8229343565
X-GitHub-Login: rschulman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230174047.9zuiyi4qj75VxxEKaWgBHSZLAOa-HNUjTdUyUp025CI@z>

I've updated the `replaceVars` to include the initial "v". That is working locally for me now.

The wasm installers you point to are "flights" that install certain functionality in a kubernetes cluster. The related binaries are tools that interact with that functionality from outside the cluster, so they're not replicated by the wasm.

Question: Yoke has a new version out since I opened this PR. Would it be better to update to that new version in this PR or to get this merged then open a new PR to bump the version? Thanks!
