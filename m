From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 2.8 -> 2.10
Date: Sun, 02 Apr 2017 07:41:01 +0000
Message-ID: <24552.c290970396@nixpkgs.nixlore.dev>
In-Reply-To: <24552@nixpkgs.nixlore.dev>
References: <24552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24552#issuecomment-290970396
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good.

By the way, I think wrapPythonPrograms is called twice, once in the `fixupPhase` and once more in the `postFixup`.
