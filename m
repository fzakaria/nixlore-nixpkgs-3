From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/keystone: init at liberty version
Date: Sun, 04 Dec 2016 22:57:13 +0000
Message-ID: <20905.rc90788861@nixpkgs.nixlore.dev>
In-Reply-To: <20905.patch.cdd4b0f07172@nixpkgs.nixlore.dev>
References: <20905@nixpkgs.nixlore.dev> <20905.patch.cdd4b0f07172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20905#discussion_r90788861
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/keystone.nix b/nixos/tests/keystone.nix
> @@ -0,0 +1,51 @@
> +{ system ? builtins.currentSystem }:

very nice smoketest!
