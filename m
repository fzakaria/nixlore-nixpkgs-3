From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Feature request: nixos-assimilate: Turn currently running system into NixOS
Date: Mon, 18 Apr 2016 09:42:54 +0000
Message-ID: <2079.c211299215@nixpkgs.nixlore.dev>
In-Reply-To: <2079@nixpkgs.nixlore.dev>
References: <2079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2079#issuecomment-211299215
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@elitak so you're saying that the changes introduced by https://github.com/NixOS/nixpkgs/commit/171d43ba4f51384670c8af0e5188c023f5bb0d94 are too brittle on other distros?

Can you perhaps try with `nixos-install` that does not have the above patch? Copying all those files around doesn't seem very efficient :(
