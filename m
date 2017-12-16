From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchurl for private resources
Date: Sat, 16 Dec 2017 21:52:36 +0000
Message-ID: <32732.c352214392@nixpkgs.nixlore.dev>
In-Reply-To: <32732@nixpkgs.nixlore.dev>
References: <32732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32732#issuecomment-352214392
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for suggesting netrc! It seems to be working nicely by placing a `netrc` file next to `default.nix`.

That's quite a hidden feature, so I dug around and found the original PR for anyone wanting to know more: https://github.com/NixOS/nix/pull/1215
