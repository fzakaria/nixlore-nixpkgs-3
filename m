From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adding a deprecated notice to libgnome-keyring-X to the "Long description"
Date: Sat, 19 May 2018 12:57:15 +0000
Message-ID: <40764.c390403263@nixpkgs.nixlore.dev>
In-Reply-To: <40764@nixpkgs.nixlore.dev>
References: <40764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40764#issuecomment-390403263
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Three things.

**First**: Libgnome-Keyring isn't marked as deprecated by mainstream, it is? I've found a github repo [1] of it.

**Second**, to the real work: can you submit a patch, adding to the last line of LongDescription something like

`"*Warning*: <this package> is deprecated! Use <that package> instead."?`

where the <packages> are their mainstream names, not Nixpkgs' ones.

**Third**, we can chase the dependent packages and patch them in order to use the new library.

Drop me a line if you need some help!

1 - https://github.com/GNOME/libgnome-keyring
