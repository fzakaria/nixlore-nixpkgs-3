From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.awkward: 0.8.7 -> 0.8.14, enable more tests
Date: Thu, 04 Apr 2019 17:39:01 +0000
Message-ID: <58969.c479994034@nixpkgs.nixlore.dev>
In-Reply-To: <58969@nixpkgs.nixlore.dev>
References: <58969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58969#issuecomment-479994034
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure of pyarrow on darwin was fixed in #58326, I just rebuilt this PR using nix-review and it all works. Not sure what goes on with ofborg.
