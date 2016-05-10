From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Have official policy for deprecating packages
Date: Tue, 10 May 2016 13:40:37 +0000
Message-ID: <15357.c218160137@nixpkgs.nixlore.dev>
In-Reply-To: <15357@nixpkgs.nixlore.dev>
References: <15357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15357#issuecomment-218160137
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same for PopcornTime. We needed to remove the package, but there is no standardized way to let users know that it was actually deprecated nor why.

@copumpkin [suggested](https://github.com/NixOS/nixpkgs/issues/15120#issuecomment-217312669) to replace the package expression with an `throw "Removed from nixpkgs. See {url to pull request}"`

Maybe create a `deprecate` function that does the same, but in a more standardized way?
