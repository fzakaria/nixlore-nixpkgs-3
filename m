From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker: SIGSEGV
Date: Fri, 28 Jul 2017 11:08:49 +0000
Message-ID: <24796.c318625500@nixpkgs.nixlore.dev>
In-Reply-To: <24796@nixpkgs.nixlore.dev>
References: <24796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24796#issuecomment-318625500
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, on https://github.com/NixOS/nixpkgs/commit/93d364f4f50ce54cd216361e4a4dd683c1933a10 no segfault on `docker push`; I suppose we can close then, re-open if happens on master.
