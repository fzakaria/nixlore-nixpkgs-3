From: "jamesray1" <jamesray1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: warning: Nix search path entry 'nixpkgs' does not exist, ignoring
Date: Sat, 22 Jun 2019 05:41:59 +0000
Message-ID: <63602.c504632934@nixpkgs.nixlore.dev>
In-Reply-To: <63602@nixpkgs.nixlore.dev>
References: <63602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63602#issuecomment-504632934
X-GitHub-Login: jamesray1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, doing those two things have made a difference.

However, running `nix-shell https://holochain.love` still gave an error.

What I did was to run `curl https://nixos.org/nix/install | sh`, as I'd installed from a tarball and probably hadn't done everything that was needed, then I ran again `nix-shell https://holochain.love`, which worked.
