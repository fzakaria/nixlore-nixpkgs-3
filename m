From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nixpkgs: add override/merging capabilities from the module system to the `nixpkgs.config` option
Date: Sun, 08 Mar 2020 16:30:06 +0000
Message-ID: <80582.c596224025@nixpkgs.nixlore.dev>
In-Reply-To: <80582@nixpkgs.nixlore.dev>
References: <80582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80582#issuecomment-596224025
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> By supporting it in the module system, we don't have to maintain one or more hacky reimplementations of this feature.

So you're basically suggesting that this should be made generally useful, right? I don't see a problem with it, I kept it in the `nixpkgs`-module for now as a POC :)
