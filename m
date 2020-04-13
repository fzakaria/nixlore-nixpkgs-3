From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] llvmPackages: 7.1.0 -> 9.0.1
Date: Mon, 13 Apr 2020 12:03:16 +0000
Message-ID: <85143.r392105275@nixpkgs.nixlore.dev>
In-Reply-To: <85143@nixpkgs.nixlore.dev>
References: <85143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85143#pullrequestreview-392105275
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This needs more work than just updating, since this is a major change for the darwin ecosystem (similar to bumping gcc for linux).

That said, I have already been preparing changes for the update, these are the initial changes I've made so far https://github.com/LnL7/nixpkgs/commits/llvm-9-update. Last week I also started an evaluation for this to get an overview of the regressions https://hydra.nixos.org/eval/1579054?compare=1575607#tabs-unfinished. The builds have also been delayed for a bit by the 20.03 release. Once that's finished we can asses what should be fixed along with the update before it can be merged.

It's probably a bit early at this point but If you'd like to help in with the effort most of these failures can most likely be reproduced on linux, like some of the fixes you've made already.
