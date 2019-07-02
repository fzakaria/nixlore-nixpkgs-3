From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make nix package easier to override
Date: Tue, 02 Jul 2019 13:28:24 +0000
Message-ID: <63857.c507676885@nixpkgs.nixlore.dev>
In-Reply-To: <63857@nixpkgs.nixlore.dev>
References: <63857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63857#issuecomment-507676885
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's here in 18.03 though:

https://github.com/NixOS/nixpkgs/blob/28a84599249cf5994b4c563fdc057bfa0ec755f2/pkgs/tools/package-management/nix/default.nix#L15

But I think I found the commit that fixed it:

https://github.com/NixOS/nixpkgs/commit/bfc72142e0b05ce103988baf4d8cff602c132a4d

Closing.
