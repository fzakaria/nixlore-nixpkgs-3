From: "eduarrrd" <eduarrrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make `nix-env -qa` include unfree packages
Date: Wed, 07 Jan 2015 21:10:59 +0000
Message-ID: <5628.c69092660@nixpkgs.nixlore.dev>
In-Reply-To: <5628@nixpkgs.nixlore.dev>
References: <5628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5628#issuecomment-69092660
X-GitHub-Login: eduarrrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about issuing a warning (which can be disabled) on nix-env -qa that unfree (and broken) are not shown by default?
