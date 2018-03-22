From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init libdmg-hfsplus, use instead of xpwn to fix Linux xcode extraction
Date: Thu, 22 Mar 2018 16:03:52 +0000
Message-ID: <34503.c375361045@nixpkgs.nixlore.dev>
In-Reply-To: <34503@nixpkgs.nixlore.dev>
References: <34503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34503#issuecomment-375361045
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to bump xcode version, as part of #37403?

I'm having more difficulties than expected with that. We ended up having to modify "stdenv" via an update to Libsystem. Since Xcode is part of the old "impure" Apple stuff, it can probably be updated separately.
