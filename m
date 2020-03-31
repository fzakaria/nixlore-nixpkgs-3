From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "nixos: default `environment.homeBinInPath` to false"
Date: Tue, 31 Mar 2020 21:04:02 +0000
Message-ID: <83881.c606874331@nixpkgs.nixlore.dev>
In-Reply-To: <83881@nixpkgs.nixlore.dev>
References: <83881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83881#issuecomment-606874331
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would argue that the more common case is to NOT have it on your path and if you need that you can opt-in to it. We have a proper release note entry documenting it. If we revert this how can we ever deprecate something?
