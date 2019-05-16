From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Issue 61250 coreutils disable test on musl
Date: Thu, 16 May 2019 16:30:25 +0000
Message-ID: <61471.c493139641@nixpkgs.nixlore.dev>
In-Reply-To: <61471@nixpkgs.nixlore.dev>
References: <61471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61471#issuecomment-493139641
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome investigation! Minor nit: if only needed for testing, should be added to `checkInputs`.  Although I don't think `tzdata` will help although I could be wrong.

As for this PR, I would prefer using upstream patch if possible... is it correct that the best patch available is the one from the mailing list? ( https://lists.gnu.org/archive/html/coreutils/2019-05/txtrygo35HvcI.txt or so )
