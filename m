From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add rubyMinimal
Date: Sun, 22 Dec 2019 12:03:09 +0000
Message-ID: <75566.c568255998@nixpkgs.nixlore.dev>
In-Reply-To: <75566@nixpkgs.nixlore.dev>
References: <75566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75566#issuecomment-568255998
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think ever user of rubyMinimal will have at least one other package that uses OpenSSL anyway.

That doesn’t necessarily hold on restricted systems or on CI systems which get redeployed on every run.

> I use gems a lot in small scripts -- how big a difference does
> Rubygems make?  I imagine it's pretty tiny.

Then let’s enable gems
