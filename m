From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grib-api: Provide python bindings
Date: Mon, 22 May 2017 14:41:33 +0000
Message-ID: <25990.c303120296@nixpkgs.nixlore.dev>
In-Reply-To: <25990@nixpkgs.nixlore.dev>
References: <25990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25990#issuecomment-303120296
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp see https://github.com/NixOS/nixpkgs/issues/19631 and https://github.com/NixOS/nixpkgs/issues/20516 (I know realise they're duplicates).

What I meant is that Python bindings are preferably put in a separate output (see multiple outputs in manual and moveToOuput function) to reduce closure size for programs that do not need the bindings.
