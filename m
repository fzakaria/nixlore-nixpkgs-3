From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.ldap3: 2.5.2 -> 2.6
Date: Wed, 10 Apr 2019 19:44:54 +0000
Message-ID: <58798.c481835188@nixpkgs.nixlore.dev>
In-Reply-To: <58798@nixpkgs.nixlore.dev>
References: <58798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58798#issuecomment-481835188
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switching back the the pypi source builds successfully for me on non-nixos linux x86_64. There don't appear to be any empty files in the output (other than `__init__.py`s), and more than one depending package identified by `nox` had tests enabled that seemed to pass...
