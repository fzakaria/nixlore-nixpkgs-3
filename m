From: "ciil" <ciil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox has broken U2F support
Date: Thu, 31 May 2018 13:21:21 +0000
Message-ID: <34747.c393527767@nixpkgs.nixlore.dev>
In-Reply-To: <34747@nixpkgs.nixlore.dev>
References: <34747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34747#issuecomment-393527767
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can't reproduce desired behavior with Firefox 60.0.1. It still errors out with the same error as before: `FIDO Client error: 1 (OTHER ERROR)`.

Chromium continues to work. Updated through `nixos-rebuild switch` from current master at 56023ac0ba5d24708a3210db7ba087ebd86e3d6c.
