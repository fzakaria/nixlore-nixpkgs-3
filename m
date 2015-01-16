From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ssh server secure configuration
Date: Fri, 16 Jan 2015 22:41:18 +0000
Message-ID: <5809.c70334566@nixpkgs.nixlore.dev>
In-Reply-To: <5809@nixpkgs.nixlore.dev>
References: <5809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-70334566
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The moduli is irrelevant if you use an ed25519-sha256(or any ecdhe) kex,
but it would be nice to specify
On Jan 16, 2015 2:40 PM, "Alexander" notifications@github.com wrote:

> In addition, services.openssh.hostKeys option in configuration.nix
> requires bits parameter, but it is not necessary or even ignored for some
> types.
> Also I will like if there will be the ability to provide custom
> "ssh/moduli" file.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/5809#issuecomment-70334412.
