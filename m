From: "tomodachi94" <tomodachi94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gradle: `nix-build` failed but `nix-shell --run ` buildPhase commands success.
Date: Wed, 13 Nov 2024 06:18:28 +0000
Message-ID: <40423.c2472540551@nixpkgs.nixlore.dev>
In-Reply-To: <40423@nixpkgs.nixlore.dev>
References: <40423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40423#issuecomment-2472540551
X-GitHub-Login: tomodachi94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure this is something we should fix, given that we have a Gradle setup hook which does 95% of the work of building such a package with Gradle: https://nixos.org/manual/nixpkgs/unstable/#gradle

I'm going to close this for now. Feel free to reopen if you think this is still worth fixing, even though we have the Gradle builder.
