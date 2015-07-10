From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove python 2.6
Date: Fri, 10 Jul 2015 11:57:01 +0000
Message-ID: <8733.c120394724@nixpkgs.nixlore.dev>
In-Reply-To: <8733@nixpkgs.nixlore.dev>
References: <8733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8733#issuecomment-120394724
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Marking as broken (or setting empty platforms) seems the easiest way to disable it while allowing to use it with an explicit opt-in. That would also stop it being built on Hydra.nixos.org, but I guess that's what we want as well (and `python26Packages` already aren't built).
