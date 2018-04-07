From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Sat, 07 Apr 2018 12:33:54 +0000
Message-ID: <38483.c379466159@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-379466159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Libgit2-glib has not released version 0.27 yet and doesn't compile with libgit 0.27 (cf. https://bugzilla.gnome.org/show_bug.cgi?id=794890).
~@FRidh Will you remove the pygit2 bump or should I do that?~ I did it myself.
