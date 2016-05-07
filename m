From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdpUnstable: 1.2.0-beta1+andoid7 -> git master
Date: Sat, 07 May 2016 15:18:30 +0000
Message-ID: <15290.c217643691@nixpkgs.nixlore.dev>
In-Reply-To: <15290@nixpkgs.nixlore.dev>
References: <15290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15290#issuecomment-217643691
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense, but without bumping the name, this will not be picked up by `nix-env -u` (at least not until `--leq` becomes default).
