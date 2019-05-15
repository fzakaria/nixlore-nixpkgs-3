From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: External state leaking into the Nix enviornment: binfmt_misc
Date: Wed, 15 May 2019 14:24:00 +0000
Message-ID: <61537.c492676722@nixpkgs.nixlore.dev>
In-Reply-To: <61537@nixpkgs.nixlore.dev>
References: <61537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61537#issuecomment-492676722
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for this to be addressed, we would need per-system Nix sandbox paths. That way we could still enable the binfmt for a builder, but just when the system matches.
