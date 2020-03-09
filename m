From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pysolfc: 2.6.4 -> 2.8.0
Date: Mon, 09 Mar 2020 22:36:03 +0000
Message-ID: <82183.c596811837@nixpkgs.nixlore.dev>
In-Reply-To: <82183@nixpkgs.nixlore.dev>
References: <82183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82183#issuecomment-596811837
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes i think it was bad reason BUT i've a doubt since i test and it works. So the issue here is that pysol.py should not be available, and it seems tkinter is propagated correctly if you use the pysol binary that i fix as default in the desktop file, so i donno yet if i've to bother the pysol.py issue.
