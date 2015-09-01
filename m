From: "edwtjo" <edwtjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] nixuser: declarative user environments
Date: Tue, 01 Sep 2015 04:30:13 +0000
Message-ID: <9250.c136582415@nixpkgs.nixlore.dev>
In-Reply-To: <9250@nixpkgs.nixlore.dev>
References: <9250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9250#issuecomment-136582415
X-GitHub-Login: edwtjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if/when this is merged into NixOS, all of the systemd.services.user.\* options should probably be removed/deprecated

This is highly debatable. It is perfectly valid for an admin to want to provide predefined user services for its users through `configuration.nix`.
