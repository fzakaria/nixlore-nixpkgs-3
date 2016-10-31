From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Mon, 31 Oct 2016 11:14:50 +0000
Message-ID: <19950.c257268567@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-257268567
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gringo` seems to be discontinued so there doesn't seem to be a place to ask if they've encountered the same issue. Note that `gringo` has been superseded by [clingo](https://github.com/potassco/clingo).

Since all other packages depending on `scons` build fine, I would prefer not to undo the commit. Therefore, could you copy the old expression of `scons` into your expression of gringo, and use that version of `scons` to build `gringo`?
