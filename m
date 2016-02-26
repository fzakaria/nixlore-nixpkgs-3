From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nix method for dynamic resource allocation (CPU cores, PCI devices)?
Date: Fri, 26 Feb 2016 22:16:49 +0000
Message-ID: <11217.c189505712@nixpkgs.nixlore.dev>
In-Reply-To: <11217@nixpkgs.nixlore.dev>
References: <11217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11217#issuecomment-189505712
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If your CI is done with nix I’m sure Hydra can be configured (or patched) to handle something like this for jobsets.

(triage) Is this still an issue @lukego or have you found a different solution in the meantime?
