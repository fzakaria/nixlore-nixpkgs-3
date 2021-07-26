From: "christian-marie" <christian-marie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Does runInLinuxVM really need "kvm" in systemFeatures?
Date: Mon, 26 Jul 2021 23:32:34 +0000
Message-ID: <67079.c887097520@nixpkgs.nixlore.dev>
In-Reply-To: <67079@nixpkgs.nixlore.dev>
References: <67079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67079#issuecomment-887097520
X-GitHub-Login: christian-marie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm happy to reopen this in the hopes that you all get a response.

The patch I mentioned is long lost and isn't particularly useful except to get a virtualised build working if you're willing to maintain a forked build-suport/docker. If you want to go down that road the clues here and code snippet should be enough to reproduce the hack, it was pretty much just the snippet in the right place.
