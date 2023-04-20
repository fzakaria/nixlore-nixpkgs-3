From: "vamega" <vamega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NIX_PATH is polluted when setting nix.nixPath
Date: Thu, 20 Apr 2023 03:31:04 +0000
Message-ID: <55273.c1515663015@nixpkgs.nixlore.dev>
In-Reply-To: <55273@nixpkgs.nixlore.dev>
References: <55273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55273#issuecomment-1515663015
X-GitHub-Login: vamega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that `extraInit` not only adds the the channels to the NIX_PATH if the channels directory exists.

Is it assumed to be then safe to deleted the `~/.nix-defexpr` directory if all channels have been removed and the system is running exclusively with flakes?
