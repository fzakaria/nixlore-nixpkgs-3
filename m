From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 18:34:27 +0000
Message-ID: <9596.c136821961@nixpkgs.nixlore.dev>
In-Reply-To: <9596@nixpkgs.nixlore.dev>
References: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136821961
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can just change top-level/all-packages to look like vault or consul or
any other of the canonical go examples I've added. They make sure the bin
derivation is the default and only the bin output is accessible to
environment functions.

On Tue, Sep 1, 2015, 11:31 devhell notifications@github.com wrote:

> @wkennington https://github.com/wkennington Thanks! So then only the
> module should be updated to reflect this, yes?
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136821366.
