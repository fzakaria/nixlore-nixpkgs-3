From: "gilligan" <gilligan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wiki: Installing Hydra on Ubuntu
Date: Thu, 24 Mar 2016 15:44:46 +0000
Message-ID: <13353.c200894460@nixpkgs.nixlore.dev>
In-Reply-To: <13353@nixpkgs.nixlore.dev>
References: <13353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13353#issuecomment-200894460
X-GitHub-Login: gilligan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This description is inaccurate. Starting with the `nix-env -i hydra`  - and even if you install hydra otherwise it will fail because there is no `.nix-profile/share/hydra` directory after successful installation. The postgres configuration is also not correct anymore.
