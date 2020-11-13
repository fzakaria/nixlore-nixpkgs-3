From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nativeBuildInputs gives non native dependencies when used with overrides in all-packages.nix
Date: Fri, 13 Nov 2020 09:21:47 +0000
Message-ID: <49526.c726649641@nixpkgs.nixlore.dev>
In-Reply-To: <49526@nixpkgs.nixlore.dev>
References: <49526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49526#issuecomment-726649641
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Perhaps we could throw or warn when we detect that an input in `nativeBuildInputs` is incompatible.
