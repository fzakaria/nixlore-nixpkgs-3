From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 77: gnome-shell-3.34.1: 1 advisory
Date: Mon, 18 Nov 2019 16:11:54 +0000
Message-ID: <73640.c555086707@nixpkgs.nixlore.dev>
In-Reply-To: <73640@nixpkgs.nixlore.dev>
References: <73640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73640#issuecomment-555086707
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a false positive, should be fixed by https://gitlab.gnome.org/GNOME/gnome-shell/commit/f0a7395b3006360905ccdc642982f9fc67378927 which is in 3.34.1 and 3.32.2.
