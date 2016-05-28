From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] improve networking: Allow to set options in resolv.conf.
Date: Sat, 28 May 2016 12:23:48 +0000
Message-ID: <11372.c222305914@nixpkgs.nixlore.dev>
In-Reply-To: <11372@nixpkgs.nixlore.dev>
References: <11372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11372#issuecomment-222305914
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the first approach is superior because that list of options is easier to inspect within Nix than the second form, which is more or less opaque to further processing. Also, as a user I don't have to know the resolvconf syntax (with leading space and all) just to set options.
