From: "rvl" <rvl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Linode Longview package and module
Date: Fri, 06 Nov 2015 23:04:05 +0000
Message-ID: <10773.c154570649@nixpkgs.nixlore.dev>
In-Reply-To: <10773@nixpkgs.nixlore.dev>
References: <10773@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10773#issuecomment-154570649
X-GitHub-Login: rvl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hello Domen,

Thanks for reviewing. I have reworked the package and module based on your comments and also from new things I have learnt about Nix.
- URL for getting the API key is now in the config help
- WRT to upstreaming patches, I feel this is unlikely to succeed because NixOS is not one of the supported OS for Linode. However I have found better ways to do the configuration which avoids patching the source.
- The commented config files are only there as placeholders so that the script doesn't fail. Fully integrating with those services exceeds my present need/ambition. With the use of `environment.etc`, the user should be able to configure if necessary.

Cheers,

Rodney
