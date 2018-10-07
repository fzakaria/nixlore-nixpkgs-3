From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: user passwords dont get removed after removing it in configuration.nix
Date: Sun, 07 Oct 2018 15:57:38 +0000
Message-ID: <47813.c427664054@nixpkgs.nixlore.dev>
In-Reply-To: <47813@nixpkgs.nixlore.dev>
References: <47813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47813#issuecomment-427664054
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you have disabled mutable users ? https://nixos.org/nixos/options.html#mutableusers
This is probably a requirement.
