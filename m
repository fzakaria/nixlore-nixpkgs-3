From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: make several kernel common-config options optional
Date: Fri, 13 Jun 2014 06:24:35 +0000
Message-ID: <2213.c45979568@nixpkgs.nixlore.dev>
In-Reply-To: <2213@nixpkgs.nixlore.dev>
References: <2213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2213#issuecomment-45979568
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do I understand it correctly that the change _only_ makes the configuration not fail when `make config` doesn't ask some of the questions? Do I understand it correctly that it is just for ease of _adding_ some overrides without patching the whole default in loosely related places?

@edolstra : maybe it is a harmless enough change to merge?
