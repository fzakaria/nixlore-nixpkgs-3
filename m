From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stage-1: fix typo that breaks resume
Date: Fri, 31 Jul 2015 14:10:07 +0000
Message-ID: <9056.c126704479@nixpkgs.nixlore.dev>
In-Reply-To: <9056@nixpkgs.nixlore.dev>
References: <9056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126704479
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fact that types don't catch everything isn't an argument against using
them. Further, most decent type systems allow you to construct more
interesting types than Int that carry more significant semantics, so that
you don't have to go using unadorned machine representations as parameters
to your functions, but can actually pass in actually meaningful values.

On Fri, Jul 31, 2015 at 10:03 AM, lethalman notifications@github.com
wrote:

> @vcunat https://github.com/vcunat so you have two ints, a and b, and
> you mistype one for the other.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/9056#issuecomment-126702010.
