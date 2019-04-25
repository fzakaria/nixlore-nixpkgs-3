From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pipenv: add virualenv to propagatedBuildInputs.
Date: Thu, 25 Apr 2019 19:20:36 +0000
Message-ID: <60045.c486804624@nixpkgs.nixlore.dev>
In-Reply-To: <60045@nixpkgs.nixlore.dev>
References: <60045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60045#issuecomment-486804624
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @berdario for the heads-up!

I guess in that case, we should drop `pew` from `propagatedBuildInputs` entirely. I grepped through `pipenv`s source code (master), and it doesn't seem to be used.
