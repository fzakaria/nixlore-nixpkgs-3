From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] NAT module: allow hot rules replace after `nixos-rebuild switch`
Date: Mon, 01 Aug 2016 15:33:07 +0000
Message-ID: <15815.c236616310@nixpkgs.nixlore.dev>
In-Reply-To: <15815@nixpkgs.nixlore.dev>
References: <15815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15815#issuecomment-236616310
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Closing this PR because now I think it's too hackish solution. The root problem is somewhat related to `network.target`, because nat, firewall, bridges and default gateway config all suffer from this problem. Hope someone will fix https://github.com/NixOS/nixpkgs/issues/16230 properly and that will fix my issue too.
