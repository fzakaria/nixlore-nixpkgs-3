From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37: fix cross-compilation
Date: Tue, 18 Dec 2018 13:45:50 +0000
Message-ID: <52481.c448225764@nixpkgs.nixlore.dev>
In-Reply-To: <52481@nixpkgs.nixlore.dev>
References: <52481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52481#issuecomment-448225764
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think by rewriting the expression somewhat it becomes possible to use `interpreter`, thereby preventing the need to go into `buildPackages`.
