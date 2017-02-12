From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Sun, 12 Feb 2017 06:21:05 +0000
Message-ID: <22669.c279199683@nixpkgs.nixlore.dev>
In-Reply-To: <22669@nixpkgs.nixlore.dev>
References: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669#issuecomment-279199683
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wow thanks - that sums up 40 minutes of troubleshooting from my part and is certainly something i cannot find in neither in `man nix-env` nor the [manual](https://nixos.org/nixos/manual/index.html#sec-package-management) nor related wiki pages [1](https://nixos.org/wiki/Howto_find_a_package_in_NixOS), [2](https://nixos.org/wiki/Nix_Installing_Packages)

Should i draft a PR for the manual then? I am thinking about something like a `Note: nix-env without explicit -A ignores packages which do not conform to license and brokennes requirements. In particular, it's intentional that nix-env -qa does not show unfree packages by default.` 

Is there any formalization of said licence/brokenness requirements or do we assume all OSS licenses and passing tests?
