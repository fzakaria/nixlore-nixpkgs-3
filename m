From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 18:13:47 +0000
Message-ID: <9596.c136815964@nixpkgs.nixlore.dev>
In-Reply-To: <9596@nixpkgs.nixlore.dev>
References: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136815964
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's split into two derivations now, you want the bin one. Sorry I didn't
track down all of these cases, anything that uses buildGoPackage is now
autosplit.

On Tue, Sep 1, 2015, 11:12 devhell notifications@github.com wrote:

> @ctheune https://github.com/ctheune No problem, thanks for looking into
> this!
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136815617.
