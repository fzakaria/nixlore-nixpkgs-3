From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.sip: rename the module from PyQt5.sip back to sip
Date: Wed, 26 Dec 2018 03:47:58 +0000
Message-ID: <52897.c449898122@nixpkgs.nixlore.dev>
In-Reply-To: <52897@nixpkgs.nixlore.dev>
References: <52897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52897#issuecomment-449898122
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think this is a good way to solve the issue. This introduces a patch that needs maintenance and may cause breakage for packages that will `import PyQt5.sip`.

The first commit is good IMO, I arrived at the same: https://github.com/NixOS/nixpkgs/pull/51846/commits/5a8b98ff1aa799e0c69b1c6d38d953d0305c1f60
