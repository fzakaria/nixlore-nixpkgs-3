From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/davmail: init
Date: Sun, 17 Feb 2019 18:34:05 +0000
Message-ID: <52096.c464492278@nixpkgs.nixlore.dev>
In-Reply-To: <52096@nixpkgs.nixlore.dev>
References: <52096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52096#issuecomment-464492278
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want to merge a PR untested. DynamicUser specifically enables some security related settings which might initially break things without the appropriate fixes.
