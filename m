From: "vu3rdd" <vu3rdd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-shell does not work when bashCompletion is enabled
Date: Tue, 28 Apr 2015 12:05:00 +0000
Message-ID: <7611.c97037557@nixpkgs.nixlore.dev>
In-Reply-To: <7611@nixpkgs.nixlore.dev>
References: <7611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7611#issuecomment-97037557
X-GitHub-Login: vu3rdd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar @peti It looks like it works just fine if I [remove the bashCompletion](https://github.com/vu3rdd/nixos/commit/55533cc4f1b88d6f84ffef476ae6a8775771ea0e#diff-21dc3425e9e14add86fcaaa2b109ef01) package. What does the bashCompletion package do?
