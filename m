From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Python: patch interpreter to handle NIX_PYTHONHOME
Date: Sun, 15 Mar 2020 08:22:06 +0000
Message-ID: <82582.c599181296@nixpkgs.nixlore.dev>
In-Reply-To: <82582@nixpkgs.nixlore.dev>
References: <82582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82582#issuecomment-599181296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, `PYTHONHOME` sets prefixes correctly, however, it does not set `sys.executable`. While this is fine for most cases, there's always cases where people do check for `sys.executable`.
