From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to start Network Time Synchronization.
Date: Sat, 29 Jun 2019 07:48:18 +0000
Message-ID: <31540.c506936820@nixpkgs.nixlore.dev>
In-Reply-To: <31540@nixpkgs.nixlore.dev>
References: <31540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31540#issuecomment-506936820
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue as peti here on nixos-unstable after doing a `nixos-rebuild switch --upgrade` today. Doing what the activation script does seems to have fixed it for me. But should we be looking running this activation script for nixos-unstable channel or no? :woman_shrugging:
