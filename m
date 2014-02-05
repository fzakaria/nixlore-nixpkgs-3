From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: konqueror could not use webkit engine
Date: Wed, 05 Feb 2014 13:12:28 +0000
Message-ID: <1670.c34164189@nixpkgs.nixlore.dev>
In-Reply-To: <1670@nixpkgs.nixlore.dev>
References: <1670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1670#issuecomment-34164189
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change the nix-expression of Konqueror so it can find webkit. But please
note, that this would likely blow up the closure massively, so better make
it optional and add konquerorWebkit = ... to all-packages.nix

On Tue, Feb 4, 2014 at 12:22 PM, linquize notifications@github.com wrote:

> Could you suggest how to do so?
> 
> —
> Reply to this email directly or view it on GitHubhttps://github.com/NixOS/nixpkgs/issues/1670#issuecomment-34050592
> .
