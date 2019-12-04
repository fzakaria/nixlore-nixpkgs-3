From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gimp-with-plugins: broken build on master
Date: Wed, 04 Dec 2019 00:10:43 +0000
Message-ID: <74950.c561415081@nixpkgs.nixlore.dev>
In-Reply-To: <74950@nixpkgs.nixlore.dev>
References: <74950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74950#issuecomment-561415081
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I knew I was forgetting something. This is likely fallout from https://github.com/NixOS/nixpkgs/commit/b6aded3cd3d445fdfca86ef2c2e90e9da0f08640.

I was partially fixing it in #74301:

https://github.com/NixOS/nixpkgs/blob/537109e9ca24c3752f992b428d638e56320e6a83/pkgs/tools/graphics/gmic-qt/default.nix#L141-L142

but a more proper fix is necessary.
