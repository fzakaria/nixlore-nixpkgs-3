From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MySQL 5.7 fails to build recently
Date: Tue, 27 Feb 2018 00:37:38 +0000
Message-ID: <35692.c368703425@nixpkgs.nixlore.dev>
In-Reply-To: <35692@nixpkgs.nixlore.dev>
References: <35692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35692#issuecomment-368703425
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One thing that really confuses me [...]

Why would that be strange?  You want to refer to a path that isn't (validly) in nix store yet.
