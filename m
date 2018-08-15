From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urbit: 0.4.5 -> 0.6.0
Date: Wed, 15 Aug 2018 23:01:18 +0000
Message-ID: <45041.c413366102@nixpkgs.nixlore.dev>
In-Reply-To: <45041@nixpkgs.nixlore.dev>
References: <45041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45041#issuecomment-413366102
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr oh yeah I missed that, thanks for repeating it here.

@bsima basically for backporting the rule number 1 is to not break anything. The releases should be stable. So the api should not have any backwards incompatible changes and you should be reasonable sure to not break any reverse dependencies.
