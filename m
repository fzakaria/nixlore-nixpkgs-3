From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests fail due to failure to download curl source
Date: Sun, 17 Jul 2016 20:22:30 +0000
Message-ID: <16983.c233201893@nixpkgs.nixlore.dev>
In-Reply-To: <16983@nixpkgs.nixlore.dev>
References: <16983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16983#issuecomment-233201893
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Eh, what? I'm unsure why would it need it. Still waiting for all things for the test to download...

For the record: you can try to run `nix-build -A tests.installer.luksroot.x86_64-linux nixos/release.nix` locally instead of pushing patches to look what Hydra does.

P.S.: here it is running locally, I'll post the results in a sec...
