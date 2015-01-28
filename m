From: "paholg" <paholg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] xflux: new package
Date: Wed, 28 Jan 2015 10:35:02 +0000
Message-ID: <6017.c71812946@nixpkgs.nixlore.dev>
In-Reply-To: <6017@nixpkgs.nixlore.dev>
References: <6017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6017#issuecomment-71812946
X-GitHub-Login: paholg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got rid of the phases line and changed fixupPhase to postFixup. However, if I get rid of the unpackPhase section, then nix throws an error as it expects the tarball to contain a directory and it does not.

I also realize now that I should have created a branch for this -- should I close this and create a new pull request on a separate branch?
