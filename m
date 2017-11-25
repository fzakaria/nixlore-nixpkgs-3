From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] system-config-printer: fix python path
Date: Sat, 25 Nov 2017 15:34:55 +0000
Message-ID: <32024.c346947664@nixpkgs.nixlore.dev>
In-Reply-To: <32024@nixpkgs.nixlore.dev>
References: <32024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32024#issuecomment-346947664
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~This was supposedly fixed by https://github.com/NixOS/nixpkgs/pull/30606#issuecomment-338378092 which is pushed since then to staging. Can you test on staging?~~

This was in already, considering `requiredPythonModules` was removed.

If it fixed it indeed, then this needs to be reverted. We really shouldn't use `--prefix PYTHONPATH`.
