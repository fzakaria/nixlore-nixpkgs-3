From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-generate-config: support fuse mounts
Date: Mon, 19 Oct 2020 06:50:10 +0000
Message-ID: <14624.c711689705@nixpkgs.nixlore.dev>
In-Reply-To: <14624@nixpkgs.nixlore.dev>
References: <14624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14624#issuecomment-711689705
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This issue is just about nixos-generate-config to detect them automatically and add them to your config before you install NixOS.
>
> Rodger that, would there be a way to contribute into that sense ? Is there a following issue (maybe this one then?) on the feature ? What would be the steps for me to implement it and contribute back ?

Yeah, you can implement that here:
https://github.com/NixOS/nixpkgs/blob/c3a05f90ed4a6c601c94f3bf0f14933c8f965d61/nixos/modules/installer/tools/nixos-generate-config.pl#L349
https://github.com/NixOS/nixpkgs/blob/c3a05f90ed4a6c601c94f3bf0f14933c8f965d61/nixos/modules/installer/tools/nixos-generate-config.pl#L406
