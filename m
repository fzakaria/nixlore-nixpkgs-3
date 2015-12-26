From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnupg (2.1) tells me it is a development version
Date: Sat, 26 Dec 2015 12:43:52 +0000
Message-ID: <11899.c167321311@nixpkgs.nixlore.dev>
In-Reply-To: <11899@nixpkgs.nixlore.dev>
References: <11899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11899#issuecomment-167321311
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs was inconsistent. The attribute `gnupg` referred to version 2.0.x, but `nix-env -i gnupg` would install version 2.1.x. Fixed in d9ad002b2c49fed8fd416cbbf6eba4962e17fa1e.
