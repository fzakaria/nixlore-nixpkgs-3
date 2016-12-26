From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: workaround for bug with dynamic libraries on darwin
Date: Mon, 26 Dec 2016 11:46:48 +0000
Message-ID: <21351.c269203887@nixpkgs.nixlore.dev>
In-Reply-To: <21351@nixpkgs.nixlore.dev>
References: <21351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21351#issuecomment-269203887
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assumed that https://github.com/NixOS/nixpkgs/issues/16357 would also be fixed by this, but it looks like something still goes wrong during the checkPhase.
