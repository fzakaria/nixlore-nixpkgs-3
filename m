From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Idea: option to make pure wrappers
Date: Sat, 20 Feb 2016 17:25:18 +0000
Message-ID: <13130.c186656351@nixpkgs.nixlore.dev>
In-Reply-To: <13130@nixpkgs.nixlore.dev>
References: <13130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13130#issuecomment-186656351
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was thinking more for nix-env installs where the program inherits from the user's environment.

How hard would it be to augment derivations with the metadata and have nix-env produce these wrapper scripts ?
