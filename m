From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Redundant DHCP support in initrd
Date: Wed, 03 Feb 2016 12:20:58 +0000
Message-ID: <12795.c179193652@nixpkgs.nixlore.dev>
In-Reply-To: <12795@nixpkgs.nixlore.dev>
References: <12795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12795#issuecomment-179193652
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

:-1:, we should be able to configure networking via `networking.*` rather than setting `boot.kernelParams`. The latter is discoverable and consistent with stage 2 network configuration.
