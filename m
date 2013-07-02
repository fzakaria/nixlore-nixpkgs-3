From: "viric" <viric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GCC versions to keep
Date: Tue, 02 Jul 2013 19:16:23 +0000
Message-ID: <699.c20368837@nixpkgs.nixlore.dev>
In-Reply-To: <699@nixpkgs.nixlore.dev>
References: <699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/699#issuecomment-20368837
X-GitHub-Login: viric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Jul 02, 2013 at 08:43:24AM -0700, Eelco Dolstra wrote:

> I removed 2.95, 4.0 and 4.1 a while back. Probably some others can be removed as well. But please don't remove 4.4 since we need it at LB :-)
> 
> All those unused gcj/gnat/gfortran instances can go IMHO.

Attention with gcc 4.3 and 4.4; ghdl depends on them.
