From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python: help does not function in --pure shell
Date: Sun, 17 Jul 2016 10:10:43 +0000
Message-ID: <17034.c233174689@nixpkgs.nixlore.dev>
In-Reply-To: <17034@nixpkgs.nixlore.dev>
References: <17034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17034#issuecomment-233174689
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed. So we need to add `less` to the `propagatedBuildInputs` of `python` then.
