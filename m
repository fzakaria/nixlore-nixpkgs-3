From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] udiskie: fix build
Date: Wed, 06 Mar 2019 21:16:13 +0000
Message-ID: <56783.c470279885@nixpkgs.nixlore.dev>
In-Reply-To: <56783@nixpkgs.nixlore.dev>
References: <56783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56783#issuecomment-470279885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As stated above,
> I'm not sure I know enough about GTK to determine which dependencies belong where.

I simply moved all non-Python dependencies out of `propagatedBuildInputs`.
