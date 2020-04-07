From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] k3s: remove extra buildInputs
Date: Tue, 07 Apr 2020 05:15:52 +0000
Message-ID: <84384.c610178514@nixpkgs.nixlore.dev>
In-Reply-To: <84384@nixpkgs.nixlore.dev>
References: <84384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84384#issuecomment-610178514
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, I'm unable to get `nix-build --arg crossSystem '{ config = "aarch64-linux"; }'` to actually work on my system so far, and I haven't figured out the failure yet.

It fails on building git well before it gets to k3s. I'll give getting it working on aarch64 a try as a separate PR when I have more time to figure out this issue.
