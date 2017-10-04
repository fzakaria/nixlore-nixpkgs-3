From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Wed, 04 Oct 2017 16:02:21 +0000
Message-ID: <30085.c334205129@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-334205129
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be worth trying to disable fontconfig-penultimate (`fontconfig.penultimate.enable = false`) and maybe enable fontconfig-ultimate (`fontconfig.ultimate.enable = true`). Maybe they have some effect on non-anti-aliased fonts.
