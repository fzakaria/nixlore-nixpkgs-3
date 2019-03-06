From: "dniku" <dniku@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: uptimed: No database
Date: Wed, 06 Mar 2019 15:36:46 +0000
Message-ID: <22437.c470154316@nixpkgs.nixlore.dev>
In-Reply-To: <22437@nixpkgs.nixlore.dev>
References: <22437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22437#issuecomment-470154316
X-GitHub-Login: dniku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue is still present under 18.09 and (I presume) `master` as [`uptimed.nix`](https://github.com/NixOS/nixpkgs/blob/b43c4d8b758a3965067b24f3796cdd532756a2ce/nixos/modules/services/system/uptimed.nix#L35) does not seem to contain any of the changes proposed here. Why is this issue closed?
