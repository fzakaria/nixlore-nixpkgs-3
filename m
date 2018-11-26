From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "zfs cannot be distributed. Disabling it in the isos."
Date: Mon, 26 Nov 2018 22:55:33 +0000
Message-ID: <51090.c441832140@nixpkgs.nixlore.dev>
In-Reply-To: <51090@nixpkgs.nixlore.dev>
References: <51090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51090#issuecomment-441832140
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@armijnhemel says:

> "if we ship the ZFS source code, then for all practical purposes the GPL has been fullfilled in my opinion. This also seems to be the opinion of Ubuntu and SFLC."

and we do distribute the source code via binary cache, and the build instructions by virtue of having nixpkgs in the image.
