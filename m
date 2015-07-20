From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] isabelle: 2014 -> 2015
Date: Mon, 20 Jul 2015 20:07:18 +0000
Message-ID: <8510.c123013677@nixpkgs.nixlore.dev>
In-Reply-To: <8510@nixpkgs.nixlore.dev>
References: <8510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8510#issuecomment-123013677
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, TeXlive as a dependency is pretty unacceptable, unless you make it conditional on an attribute that is false by default, so that people can enable it if they really want to.
