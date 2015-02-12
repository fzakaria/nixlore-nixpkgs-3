From: "pikajude" <pikajude@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build GHC HEAD from git checkout
Date: Thu, 12 Feb 2015 19:20:43 +0000
Message-ID: <6309.c74134151@nixpkgs.nixlore.dev>
In-Reply-To: <6309@nixpkgs.nixlore.dev>
References: <6309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6309#issuecomment-74134151
X-GitHub-Login: pikajude
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should just be a simple `patchShebangs .` in `postUnpack`, surely? Can push a fix
