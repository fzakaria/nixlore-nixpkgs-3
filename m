From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Users can't run "nix-collect-garbage -d" any more
Date: Sat, 03 Oct 2015 08:48:02 +0000
Message-ID: <6244.c145220697@nixpkgs.nixlore.dev>
In-Reply-To: <6244@nixpkgs.nixlore.dev>
References: <6244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6244#issuecomment-145220697
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since then it was rewritten from perl to c++ and some issues in that were fixed already. I've never noticed this problem so I can't say. (I don't use `-d`, prune links manually, and **`2> /dev/null`**.)
