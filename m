From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Hydra] nixos tests often fails due to timeouts, blocking channel updates
Date: Sat, 19 Jan 2019 18:26:00 +0000
Message-ID: <53935.c455803689@nixpkgs.nixlore.dev>
In-Reply-To: <53935@nixpkgs.nixlore.dev>
References: <53935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53935#issuecomment-455803689
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was that backdoor mainly for developer access or are there other benefits?

Could the backdoor be kept, but not the default console, and neither the console used by the VM tests? Could the backdoor be kept under an option and/or an attibute so e.g. `nix-build nixos/release.nix -A tests.login.withBackdoor.x86_64-linux` would point to the backdoored variant?

Anything wrong in the statements?
