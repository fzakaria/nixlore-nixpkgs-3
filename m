From: "michaelpj" <michaelpj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Systemd units associated with packages don't get picked up
Date: Sun, 04 Nov 2018 16:43:28 +0000
Message-ID: <42434.c435685166@nixpkgs.nixlore.dev>
In-Reply-To: <42434@nixpkgs.nixlore.dev>
References: <42434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42434#issuecomment-435685166
X-GitHub-Login: michaelpj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that this is home-manager's problem at the user level any more that all the other stuff that `nix-env` installs is home-manager's problem.

IMO `systemd.packages` is just a bug.

I can close this issue, but I think it's helpful to have it here since the other issue doesn't describe the problem that arises, but rather the underlying cause, so this is useful for people who might hit the same problem.
