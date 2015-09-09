From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: setting LD_LIBRARY_PATH breaks meld, ansible, possibly any Python app in Nixpkgs that use lib-dynload
Date: Wed, 09 Sep 2015 07:43:14 +0000
Message-ID: <9186.c138813993@nixpkgs.nixlore.dev>
In-Reply-To: <9186@nixpkgs.nixlore.dev>
References: <9186@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9186#issuecomment-138813993
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe there are a few special vars that just should matter, e.g. LD_PRELOAD, etc.
