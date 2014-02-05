From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add normal theme support for slim and slimlock
Date: Wed, 05 Feb 2014 12:56:26 +0000
Message-ID: <1682.c34163133@nixpkgs.nixlore.dev>
In-Reply-To: <1682@nixpkgs.nixlore.dev>
References: <1682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1682#issuecomment-34163133
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I understand this correctly, this creates two different ways to configure slim's theme (services.xserver.displayManager.slim.theme and an override).  Wouldn't it be better for slimlock to pick up slim's current theme in some way (e.g. from the $SLIM_THEMESDIR environment variable)?
