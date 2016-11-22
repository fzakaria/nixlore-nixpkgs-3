From: "kampfschlaefer" <kampfschlaefer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] containers module: Add tmpfs options
Date: Tue, 22 Nov 2016 13:30:24 +0000
Message-ID: <20557.c262240642@nixpkgs.nixlore.dev>
In-Reply-To: <20557@nixpkgs.nixlore.dev>
References: <20557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20557#issuecomment-262240642
X-GitHub-Login: kampfschlaefer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

hey @fpletz and @kampka 

I just noticed that the new test is not activated in nixos/release.nix, so the test is currently not executed on hydra.

(Classic oversight my first PRs also had :wink: )
