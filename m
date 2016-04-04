From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Fix gradle on Linux to find libstdc++.so.6 reference.
Date: Mon, 04 Apr 2016 23:09:56 +0000
Message-ID: <14454.c205536147@nixpkgs.nixlore.dev>
In-Reply-To: <14454@nixpkgs.nixlore.dev>
References: <14454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14454#issuecomment-205536147
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, this shouldn't be necessary. But it is necessary if the user has bad state in their `~/.gradle` directory. Does the gradle binary build from `master` not work even with a clean `~/.gradle` directory?
