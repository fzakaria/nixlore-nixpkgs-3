From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix-env -u replaced go with go-yaml
Date: Mon, 09 Feb 2015 08:57:28 +0000
Message-ID: <6243.c73475649@nixpkgs.nixlore.dev>
In-Reply-To: <6243@nixpkgs.nixlore.dev>
References: <6243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6243#issuecomment-73475649
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Btw python does something similar, e.g. `python3.4-Pillow-2.3.0`. So I guess I'm going to remove the dash between go and the version, but not putting it after the package name. Otherwise you get the same behavior except with go 1.4 and go 1.3 for the same package.

Considering this a bug.
