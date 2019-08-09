From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/beegfs: mark as broken
Date: Fri, 09 Aug 2019 10:48:18 +0000
Message-ID: <66352.c519874116@nixpkgs.nixlore.dev>
In-Reply-To: <66352@nixpkgs.nixlore.dev>
References: <66352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66352#issuecomment-519874116
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

*If* this gets completely removed, I'd like to have a `mkRemovedOptionModule` (or two actually, one for the enable option and one for the others), and a `throw` for the package.
