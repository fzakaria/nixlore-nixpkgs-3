From: "wkennington" <wkennington@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing can't start because it can't find its binary
Date: Tue, 01 Sep 2015 18:23:22 +0000
Message-ID: <9596.c136819426@nixpkgs.nixlore.dev>
In-Reply-To: <9596@nixpkgs.nixlore.dev>
References: <9596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136819426
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

pkgs.syncthing.bin contains the syncthing binary, not pkgs.syncthing which
is actually now pkgs.syncthing.dev and contains source and object files.

On Tue, Sep 1, 2015, 11:21 devhell notifications@github.com wrote:

> @wkennington https://github.com/wkennington Sorry, I'm not sure I
> understand.
> 
> —
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/issues/9596#issuecomment-136818708.
