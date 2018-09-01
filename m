From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pam: Include the "cue" option to the pam_u2f.so invocation.
Date: Sat, 01 Sep 2018 20:53:34 +0000
Message-ID: <45905.c417886384@nixpkgs.nixlore.dev>
In-Reply-To: <45905@nixpkgs.nixlore.dev>
References: <45905@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45905#issuecomment-417886384
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just now managed to figyure out how to replace the pam.nix with my fork's version (disabledModules + import) and here's the [before](https://nc.ddna.co/index.php/s/FJBk4qQLJ72DPDF) and [after](https://nc.ddna.co/index.php/s/cDBxLkHmJm8t72E) -- in the "before" i tapped the u2f token after a couple seconds, then my `echo "foo"` went through, on the second you can see the prompt added by `cue`
