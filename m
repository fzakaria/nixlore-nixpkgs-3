From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Reinstate GHC v8.0.1
Date: Wed, 27 Sep 2017 13:51:45 +0000
Message-ID: <29791.c332527597@nixpkgs.nixlore.dev>
In-Reply-To: <29791@nixpkgs.nixlore.dev>
References: <29791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29791#issuecomment-332527597
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand what makes 8.0.1 any different from 6.10.4.

The latter is different because it is the latest version of the 6.10.x branch, but the former is not the latest version of the 8.0.x branch.

Anyhow, support for GHC 6.10.x is completely broken in Nixpkgs and it's only a matter of time before someone removes that old compiler, too.

> Was there anything wrong with 8.0.1 support in nixpkgs meanwhile?

It was generating maintenance costs that I was unwilling to take on. If you still need the old compiler, then feel free to (a) use an older version of Nixpkgs, such as the 17.09 release branch, or (b) add it to your current package set by means of a local override and perform the necessary maintenance yourself. Please don't expect me to do that for you.
