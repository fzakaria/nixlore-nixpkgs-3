From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild / install-grub.pl broken in current master (may break upgrading between major NixOS releases)
Date: Tue, 07 Oct 2014 23:05:02 +0000
Message-ID: <4236.c58277277@nixpkgs.nixlore.dev>
In-Reply-To: <4236@nixpkgs.nixlore.dev>
References: <4236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4236#issuecomment-58277277
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Confirmed that all the steps are required. Going between the arbitrary commits: 
- 6d068be -> 4b072cf
- 1ed9434 -> 2a1bb4a
- 2a1bb4a -> 4b072cf

This gets triggered when the nix package upgrading between 1.7->1.8 and it seems to be related to its bootstrap process.
