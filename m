From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make buildEnv overridable
Date: Mon, 31 Jul 2017 19:21:26 +0000
Message-ID: <27780.c319169548@nixpkgs.nixlore.dev>
In-Reply-To: <27780@nixpkgs.nixlore.dev>
References: <27780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27780#issuecomment-319169548
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be cleaner to put `makeOverridable` in the expression, i.e., before calling the package expression. Though it doesn't really matter...
