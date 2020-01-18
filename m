From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: List-generations empty.
Date: Sat, 18 Jan 2020 03:00:00 +0000
Message-ID: <31351.c575860030@nixpkgs.nixlore.dev>
In-Reply-To: <31351@nixpkgs.nixlore.dev>
References: <31351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31351#issuecomment-575860030
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, there should be something that makes it more obvious for users to discover that `nix-env --list-generations --profile /nix/var/nix/profiles/system` is the right thing to use for NixOS generations.

Perhaps we should have `nixos-env` that sets the `--profile` by default?
