From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-info: multi-user? "no" when run as root
Date: Tue, 26 Mar 2019 15:09:09 +0000
Message-ID: <58254.c476693248@nixpkgs.nixlore.dev>
In-Reply-To: <58254@nixpkgs.nixlore.dev>
References: <58254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/58254#issuecomment-476693248
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm. I think the `master` version indeed checks for `nixbld` and works the same for user and for root.
