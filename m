From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Mon, 25 Apr 2016 12:10:39 +0000
Message-ID: <14694.c214286030@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-214286030
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  `.drv`s are not very nice to diff...

Just a few hours ago I used `kdiff3` on derivations and it handled them quite well, wrapping and highlighting the differing stuff. (It helped me to find the root of #14965.)
