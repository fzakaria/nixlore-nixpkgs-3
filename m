From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bringing up aarch64 target
Date: Mon, 25 Apr 2016 10:33:23 +0000
Message-ID: <13042.c214256602@nixpkgs.nixlore.dev>
In-Reply-To: <13042@nixpkgs.nixlore.dev>
References: <13042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13042#issuecomment-214256602
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Good to see that's being addressed. Cross-compiling on Nix is still somewhat confusing to me.

@bjornfor I recently heard that Fedora/RedHat also replaces all config.\* files for all packages: https://git.fedorahosted.org/cgit/redhat-rpm-config/commit/?id=0a68ef9360bc52f57cabbd90bc5deb8fd502b37e
It might be an option (in the future) to have it enabled for all architectures, not just for aarch64. I'm guessing it affects enough packages to require a massive rebuild.
