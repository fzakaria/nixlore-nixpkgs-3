From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hdaps: automatically enable the hdapsd kernel module
Date: Sun, 24 Feb 2019 19:20:08 +0000
Message-ID: <56309.c466807504@nixpkgs.nixlore.dev>
In-Reply-To: <56309@nixpkgs.nixlore.dev>
References: <56309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56309#issuecomment-466807504
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like the collision is intended:
https://github.com/evgeni/tp_smapi/blob/master/README#L38
mentions that this module is a patched version of the upstream one with improved functionality which is
meant to replace the upstream one.
