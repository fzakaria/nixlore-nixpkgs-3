From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefoxPackages.*: remove unsupported packages, clean up derivation
Date: Tue, 03 Mar 2020 18:01:15 +0000
Message-ID: <79115.c594085660@nixpkgs.nixlore.dev>
In-Reply-To: <79115@nixpkgs.nixlore.dev>
References: <79115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79115#issuecomment-594085660
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 20:26 02.03.20, volth wrote:
> So now `i686-linux` has no Firefox at all, right?

Before going back to picking an ancient version of version why not use
the `-bin` packages? That should be available for i686-linux.

Per our defintion that is currently unfree. The other one would be
"insecure". Choose your pain. I'd probably take a bit of unfree-ish
software over insecure.
