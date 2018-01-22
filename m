From: "gbuisson" <gbuisson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-install fails with error: path '/nix/store/gy4yv67gv3j6in0lalw37j353zdmfcwm-nix-1.11.16' is not valid
Date: Mon, 22 Jan 2018 17:06:52 +0000
Message-ID: <33990.c359494292@nixpkgs.nixlore.dev>
In-Reply-To: <33990@nixpkgs.nixlore.dev>
References: <33990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33990#issuecomment-359494292
X-GitHub-Login: gbuisson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann yes I did, that's what produces the error above
I also tried using -f '<nixpkgs/nixos>' but it's like it doesn't use the git checkout.
I also desperately tried using the unstable channel but same outcome.

I think I'm going to try using the "in place" installer script.
