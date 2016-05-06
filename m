From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchFromGithub packages should imply github url in metadata
Date: Fri, 06 May 2016 08:01:41 +0000
Message-ID: <15227.c217374814@nixpkgs.nixlore.dev>
In-Reply-To: <15227@nixpkgs.nixlore.dev>
References: <15227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15227#issuecomment-217374814
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `fetchFromGithub` shouldn't have a meta attribute since it's not a package.

Technically, we could use e.g. `passthru.homepage` or some other location. `src.meta` is  already referenced on a few dozen places in nixpkgs, but that should be easy to mass-replace.
