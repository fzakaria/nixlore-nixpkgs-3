From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fusermount suid wrapper not in PATH in builds
Date: Wed, 14 Jan 2015 07:33:21 +0000
Message-ID: <5654.c69878995@nixpkgs.nixlore.dev>
In-Reply-To: <5654@nixpkgs.nixlore.dev>
References: <5654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5654#issuecomment-69878995
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I no longer have a pressing need for a solution, but my workaround is definitely a compromise. As far as I can tell, this issue still represents a limitation of nix that isn't strictly necessary. There exists a whitelist of suid-safe programs which is used to make them available in a normal NixOS environment, right? Is there any reason that same whitelist couldn't be used to provide suid wrappers in a build environment in the same manner?
