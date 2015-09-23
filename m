From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x42-plugins: add xz so it can unpack itself
Date: Wed, 23 Sep 2015 15:07:09 +0000
Message-ID: <10019.c142632874@nixpkgs.nixlore.dev>
In-Reply-To: <10019@nixpkgs.nixlore.dev>
References: <10019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10019#issuecomment-142632874
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It certainly should work without including `xz`, but I want to inspect http://hydra.nixos.org/build/26145249 more closely. It could be that it's transient and e.g. it just got killed in precisely bad moment for some reason.
