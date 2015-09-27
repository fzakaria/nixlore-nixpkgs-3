From: "datakurre" <datakurre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: darwin: python multiprocessing broken with sandboxed build
Date: Sun, 27 Sep 2015 21:09:21 +0000
Message-ID: <10092.c143595223@nixpkgs.nixlore.dev>
In-Reply-To: <10092@nixpkgs.nixlore.dev>
References: <10092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10092#issuecomment-143595223
X-GitHub-Login: datakurre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be enough to force HAVE_SEM_OPEN in configure, somehow.
