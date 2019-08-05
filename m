From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] make nixos.stateVersion mandatory
Date: Mon, 05 Aug 2019 16:01:00 +0000
Message-ID: <65314.c518294716@nixpkgs.nixlore.dev>
In-Reply-To: <65314@nixpkgs.nixlore.dev>
References: <65314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-518294716
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That sure would be the least-invasive solution for now, but copy-pasting it around doesn't sound very nice. Maybe an internal option `system.warnStateVersionUnset` which modules like postgres can set to `true` would be better. I like this as a temporary solution
