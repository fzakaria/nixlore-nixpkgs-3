From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos copySystemConfiguration: enable by default
Date: Wed, 13 Jul 2016 15:55:08 +0000
Message-ID: <16922.c232400353@nixpkgs.nixlore.dev>
In-Reply-To: <16922@nixpkgs.nixlore.dev>
References: <16922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16922#issuecomment-232400353
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed we cannot enable this option by default because `<nixos-config>` is not always used, e.g. in NixOps deployments.
