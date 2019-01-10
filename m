From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mozo (menu editor) does not work in MATE
Date: Thu, 10 Jan 2019 16:19:03 +0000
Message-ID: <53758.c453155829@nixpkgs.nixlore.dev>
In-Reply-To: <53758@nixpkgs.nixlore.dev>
References: <53758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53758#issuecomment-453155829
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`./autogen.sh` by the way pretty much just calls `mate-autogen`, which has a `check_m4macros` function, which maybe is doing something stupid.
