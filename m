From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs: clarify package and module option naming
Date: Mon, 11 Dec 2017 22:26:59 +0000
Message-ID: <31668.c350879024@nixpkgs.nixlore.dev>
In-Reply-To: <31668@nixpkgs.nixlore.dev>
References: <31668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31668#issuecomment-350879024
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure why the attribute name is `nixUnstable` and not `nix-unstable`. I guess there is some historical significance? My gut feeling is that the attribute name should be `nix-unstable` (with a `nixUnstable` entry in `aliases.nix`).
