From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add writeOnly options to the module system
Date: Mon, 05 Nov 2018 12:40:53 +0000
Message-ID: <49766.c435860139@nixpkgs.nixlore.dev>
In-Reply-To: <49766@nixpkgs.nixlore.dev>
References: <49766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49766#issuecomment-435860139
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Users will need to set it. I have written this for use in `config.nixpkgs.localSystem`

Edit: It also applies to `nixpkgs.pkgs`. Module authors should use the `pkgs` *argument* instead.
