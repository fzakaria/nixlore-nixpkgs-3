From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs expression broken by python package `uncompyle6`
Date: Sun, 02 Oct 2016 12:36:10 +0000
Message-ID: <19160.c250969202@nixpkgs.nixlore.dev>
In-Reply-To: <19160@nixpkgs.nixlore.dev>
References: <19160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19160#issuecomment-250969202
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm _really_ sorry for the trouble. Of course the changes were tested (they cause a huge rebuild including 3x webkitgtk24x) yesterday. In the mean time there were overlapping changes (see pr for details) that I fixed and tested again. Then cherry-picked the hypothesis ~~update~~ commit range but forgot the first commit is not included. Will try to be more careful in the future..
