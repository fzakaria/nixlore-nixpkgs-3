From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Throw error for removed nix-repl attribute
Date: Sun, 26 Aug 2018 07:18:17 +0000
Message-ID: <45636.c416019440@nixpkgs.nixlore.dev>
In-Reply-To: <45636@nixpkgs.nixlore.dev>
References: <45636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45636#issuecomment-416019440
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, saying «no longer maintained» about software that has less annoyances than some of the new Nix 2.0 commands (I am comparing with the `nix` command, not with the package as a whole that includes working inherited tools) and that is normally used in a non-security-sensitive way (your Nixpkgs checkout is untrusted → you have already lost) doesn't sound like a strong argument in favour of anything. Globally, software maintenance is a problem to eventually remove, not a goal in itself, and Nix allows some pretty cheap workarounds for this problem.
