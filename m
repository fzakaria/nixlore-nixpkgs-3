From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Replace `command-not-found' with nix-index
Date: Sun, 16 Jan 2022 10:37:20 +0000
Message-ID: <39789.c1013850776@nixpkgs.nixlore.dev>
In-Reply-To: <39789@nixpkgs.nixlore.dev>
References: <39789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39789#issuecomment-1013850776
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we're on the subject, how does nix-locate get the db? C-n-f gets it via the channel, but that is not available in flakes. It would be nice to have a mapping from Hydra build commitishes to nix-locate-bin-only output hashes
