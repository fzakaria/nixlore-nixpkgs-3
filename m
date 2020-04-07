From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos-containers: fix atomic restart
Date: Tue, 07 Apr 2020 14:27:59 +0000
Message-ID: <80169.c610419343@nixpkgs.nixlore.dev>
In-Reply-To: <80169@nixpkgs.nixlore.dev>
References: <80169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80169#issuecomment-610419343
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure which approach is referred to by "this", whether it's [this PR](https://github.com/NixOS/nixpkgs/pull/80169), or the one referencing it (https://github.com/NixOS/nixpkgs/pull/84608). I don't think any of these two should be backported to 20.03. It's too late for that, and I don't want to cause breakages that late in the release cycle.
