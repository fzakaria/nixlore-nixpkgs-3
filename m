From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GNOME characters not launcable via GNOME shell
Date: Wed, 07 Mar 2018 18:29:52 +0000
Message-ID: <31168.c371236482@nixpkgs.nixlore.dev>
In-Reply-To: <31168@nixpkgs.nixlore.dev>
References: <31168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31168#issuecomment-371236482
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, it was polari after all, I had to modify wrapGAppsHook for it (https://github.com/NixOS/nixpkgs/pull/27320/files#diff-c90743a6f7cfce0259c1e97010a37bdb). [This](https://gitlab.gnome.org/GNOME/polari/commit/f5dce05bb32b4409b32ff18ab5b7a71d27a02bfd) is how they fixed it, maybe we can convince GNOME Characters to do the same.
