From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Thu, 06 Sep 2018 16:20:31 +0000
Message-ID: <46032.c419155431@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-419155431
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm puzzled. Binary pytorch package on nixos-unstable somehow doesnt have incorrect RPATH entry (Tested at ca2ba44cab4). Moreother, quite long number of self tests were disabled, I'm not sure they all were failing because of conflicts with build system.  For example, during my experiments I stumbled upon this https://github.com/pytorch/pytorch/issues/11133
