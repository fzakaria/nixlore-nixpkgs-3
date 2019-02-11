From: "AMDphreak" <AMDphreak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to add a user to the sudoers
Date: Mon, 11 Feb 2019 10:10:27 +0000
Message-ID: <19283.c462274637@nixpkgs.nixlore.dev>
In-Reply-To: <19283@nixpkgs.nixlore.dev>
References: <19283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19283#issuecomment-462274637
X-GitHub-Login: AMDphreak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding a "wheel" group in the user declaration failed to create the "wheel" group during `nixos-rebuild build`.
