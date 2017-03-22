From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cmake default install prefix is wrong
Date: Wed, 22 Mar 2017 18:52:32 +0000
Message-ID: <24215.c288502645@nixpkgs.nixlore.dev>
In-Reply-To: <24215@nixpkgs.nixlore.dev>
References: <24215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24215#issuecomment-288502645
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure we should encourage installing in other ways than through nix.  It seems e.g. likely that the projects will pick up dependencies on some /nix/store paths and those can be later garbage-collected.
