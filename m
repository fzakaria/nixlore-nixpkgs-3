From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] WIP: EDK2, OVMF.fd: fixes for cross-compilation + dependencies + armv7l
Date: Wed, 02 Jan 2019 19:16:53 +0000
Message-ID: <53064.c450956613@nixpkgs.nixlore.dev>
In-Reply-To: <53064@nixpkgs.nixlore.dev>
References: <53064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53064#issuecomment-450956613
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've taken some of your Python-related changes and fixed cross-compilation of Python packages in https://github.com/NixOS/nixpkgs/pull/53123. At least, it mostly seems to work. `numpy` not yet.
