From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 18:40:24 +0000
Message-ID: <9596.c136823589@nixpkgs.nixlore.dev>
In-Reply-To: <9596@nixpkgs.nixlore.dev>
References: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136823589
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah just exchange that part with a callPackage. I'll fix this when I land.

On Tue, Sep 1, 2015, 11:39 devhell notifications@github.com wrote:

> @wkennington https://github.com/wkennington I might be an idiot, but
> syncthing isn't in goPackages.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136823375.
