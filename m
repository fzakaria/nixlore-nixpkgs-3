From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-rebuild: elevate privileges when necessary
Date: Thu, 16 May 2019 12:32:49 +0000
Message-ID: <57333.c493048194@nixpkgs.nixlore.dev>
In-Reply-To: <57333@nixpkgs.nixlore.dev>
References: <57333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57333#issuecomment-493048194
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I think it's better to be explicit about executing commands that need root privileges. With this patch, `nixos-rebuild` will silently run as root if sudo happens to have cached credentials for the calling user.
