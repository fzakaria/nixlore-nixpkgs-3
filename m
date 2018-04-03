From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gvfs: fix non-deterministic build failure
Date: Tue, 03 Apr 2018 15:25:17 +0000
Message-ID: <38392.c378290055@nixpkgs.nixlore.dev>
In-Reply-To: <38392@nixpkgs.nixlore.dev>
References: <38392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38392#issuecomment-378290055
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gnome3.gvfs` depends on `webkitgtk` (through `gnome-online-accounts`) which isn't cached on master so will probably fail.
