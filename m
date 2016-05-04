From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multi architecture ISO
Date: Wed, 04 May 2016 18:53:49 +0000
Message-ID: <15206.c216964617@nixpkgs.nixlore.dev>
In-Reply-To: <15206@nixpkgs.nixlore.dev>
References: <15206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15206#issuecomment-216964617
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you exclude via chips which are not common at all, there was an atom
from 2009 (N280) that was 32bit only. Otherwise you have to go back to pre
core2 / amd64 era which began in 2006. This stuff should be mostly gone at
this point.

On Wed, May 4, 2016, 8:16 AM Daniel Peebles notifications@github.com
wrote:

> What's the average age of a machine that can only run 32-bit code these
> days? It doesn't seem very valuable to me to invest effort in supporting a
> "dying" platform, and furthermore to impose a cost on all users to support
> that platform.
> 
> —
> You are receiving this because you are subscribed to this thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/15206#issuecomment-216897463
