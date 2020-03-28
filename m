From: "kolloch" <kolloch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: Add "-r" to cp to make it work under Mac OS
Date: Sat, 28 Mar 2020 23:17:37 +0000
Message-ID: <83488.c605532410@nixpkgs.nixlore.dev>
In-Reply-To: <83488@nixpkgs.nixlore.dev>
References: <83488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83488#issuecomment-605532410
X-GitHub-Login: kolloch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No worries, @andir! "Wo gehobelt wird, da Fallen Spaene."

Back to this PR. Given 

1. that the problem only appears with `release = false`  
2. and I made thinks better by actually adding tests that ensure that no random junk files pop up for binaries and rlibs,

I think that the PR is in reasonable shape now. If you have any actionable feedback, let me now.
