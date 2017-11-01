From: "bugaev" <bugaev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Asymptote runtime problem in "three" module
Date: Wed, 01 Nov 2017 19:37:54 +0000
Message-ID: <31097.c341215868@nixpkgs.nixlore.dev>
In-Reply-To: <31097@nixpkgs.nixlore.dev>
References: <31097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31097#issuecomment-341215868
X-GitHub-Login: bugaev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@7c6f434c: Could you please suggest how to run nix-shell? As an inexperienced user, I may be missing some crucial context to your advise.

I tried `nix-shell --pure` as is and got this:

> error: getting status of ‘/home/bugaev/PROG/ASYMPTOTE/default.nix’: No such file or directory`

Then I copied Asymptote's default.nix into the current dir: `cp /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/pkgs/tools/graphics/asymptote/default.nix . ` and tried `nix-shell --pure` again. 
This time I got the following error message:

> error: cannot auto-call a function that has an argument without a default value (‘stdenv’)
