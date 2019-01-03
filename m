From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pypy3: remove runtime-wrapper
Date: Thu, 03 Jan 2019 11:20:00 +0000
Message-ID: <52635.c451116256@nixpkgs.nixlore.dev>
In-Reply-To: <52635@nixpkgs.nixlore.dev>
References: <52635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52635#issuecomment-451116256
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added derivations for using prebuilt PyPy to https://github.com/NixOS/nixpkgs/pull/53123. Using those for translating/building speeds it up considerably. Also, what do you think of separating the translating/building from the installing (and testing)?
