From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xonsh: source NixOS environment
Date: Wed, 22 Apr 2020 08:02:56 +0000
Message-ID: <84330.r397939543@nixpkgs.nixlore.dev>
In-Reply-To: <84330@nixpkgs.nixlore.dev>
References: <84330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84330#pullrequestreview-397939543
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

It sounds like a good idea. The only problem is that if new aliases were to be addded to NixOS the list will have to be update manually, however `environment.shellAliases` doesn't change often so I guess it's all right.

Reviewed-by: rnhmjoj <rnhmjoj@users.noreply.github.com>
