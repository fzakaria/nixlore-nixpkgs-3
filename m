From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gzip and others implicitly rely on xz utility, which is inconsistent with the manual's description of the stdenv
Date: Mon, 06 Oct 2014 18:14:31 +0000
Message-ID: <4393.c58063958@nixpkgs.nixlore.dev>
In-Reply-To: <4393@nixpkgs.nixlore.dev>
References: <4393@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4393#issuecomment-58063958
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fair enough. On my phone now so can't check staging manual, but I assume this just means the manual should be updated? It would be handy if there were a machine-generated list of things in stdenv so we don't have to rely on people to keep it in sync! It also makes my life easier as a maker of stdenvs :)

> On Oct 6, 2014, at 11:27, Vladimír Čunát notifications@github.com wrote:
> 
> I think xz was in the final stdenv for years, as upstreams tend to use it to compress releases. Recently it may have changed where it is needed/used during stdenv bootstrapping.
> 
> BTW, note that the staging branch is often ahead of master in stdenv changes.
> 
> —
> Reply to this email directly or view it on GitHub.
