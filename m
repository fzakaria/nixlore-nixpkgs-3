From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sat, 27 Oct 2018 13:05:04 +0000
Message-ID: <49147.c433618594@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-433618594
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `# Tries to write in /var/tmp/.imageio`
> `doCheck = false;`

Maybe we can patch the tests to make them run? Or maybe it's sufficient to set some environment variable like `$TMP`.
