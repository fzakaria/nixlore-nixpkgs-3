From: "Prince213" <Prince213@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jelu: init at 0.90.5
Date: Tue, 17 Feb 2026 11:37:37 +0000
Message-ID: <473285.rc2816587102@nixpkgs.nixlore.dev>
In-Reply-To: <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
References: <473285@nixpkgs.nixlore.dev> <473285.patch.466c3abc351b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473285#discussion_r2816587102
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260217113737.1-bkR6K22LQWBVdFLso5EhtRm4e9RuBxZJEsWGpwk9k@z>

> diff --git a/nixos/tests/jelu.nix b/nixos/tests/jelu.nix
> @@ -0,0 +1,22 @@
> +import ./make-test-python.nix (

I'm not sure how you ended up with runTest and this (which is used for handleTest), but you should follow https://github.com/NixOS/nixpkgs/issues/386873 for migration.
