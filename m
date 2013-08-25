From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vte: patch for alt key
Date: Sun, 25 Aug 2013 16:31:16 +0000
Message-ID: <858.c23230743@nixpkgs.nixlore.dev>
In-Reply-To: <858@nixpkgs.nixlore.dev>
References: <858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/858#issuecomment-23230743
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I know:
1. this patch works only for gtk2,
2. new version of vte works only for gtk3
I was trying to build pkgs.gnome3.gnome_terminal to test if alt key works there (and to fix it with this patch if it does not) but I get errors, mostly by missing packages in buildInputs, but I guess that is for another topic.
