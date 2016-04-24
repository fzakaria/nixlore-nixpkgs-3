From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS manual should always use correct NixOS version
Date: Sun, 24 Apr 2016 17:24:25 +0000
Message-ID: <14946.c214003773@nixpkgs.nixlore.dev>
In-Reply-To: <14946@nixpkgs.nixlore.dev>
References: <14946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14946#issuecomment-214003773
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The offending line is here: https://github.com/NixOS/nixpkgs/blob/25387a1bedefb391db9f8585cfa1d160fc3bacfe/nixos/doc/manual/development/sources.xml#L42

Some kind of variable for the version/commitsha would be nice, but I don't see any variables being used anywhere else in the manual. It seems that [the nix expression for the manual](https://github.com/NixOS/nixpkgs/blob/25387a1bedefb391db9f8585cfa1d160fc3bacfe/nixos/doc/manual/default.nix#L100) also doesn't have any variables. I'm guessing they need to be introduced?

Or should the manual stay static and just update it for now?
