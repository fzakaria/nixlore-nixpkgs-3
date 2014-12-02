From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Updates mono, fsharp and monodevelop
Date: Tue, 02 Dec 2014 17:48:29 +0000
Message-ID: <5041.c65272555@nixpkgs.nixlore.dev>
In-Reply-To: <5041@nixpkgs.nixlore.dev>
References: <5041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5041#issuecomment-65272555
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No idea what happened. What I observe is that trying to build gtksourceviewsharp fails with message “library requirements (gnome-sharp-2.0 >= 1.9.0) not met”.

Since no derivation in nixpkgs depend on it, I suggest to remove it.

Concerning monodevelop, I have managed to build some non-trivial programs with it (e.g., Dafny).
