From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups: 2.2.12 -> 2.3.0
Date: Fri, 11 Oct 2019 17:32:02 +0000
Message-ID: <70969.c541154970@nixpkgs.nixlore.dev>
In-Reply-To: <70969@nixpkgs.nixlore.dev>
References: <70969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70969#issuecomment-541154970
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

do you mind switching this to the staging branch? master should really only be targeted if it's <100 rebuilds, a security patch, or fixing an already broken build.

Otherwise people may have to build hundreds of packages to test their own PR.
