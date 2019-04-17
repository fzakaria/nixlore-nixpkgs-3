From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome File manager doesn't work in 19.03
Date: Wed, 17 Apr 2019 16:53:57 +0000
Message-ID: <59772.c484173289@nixpkgs.nixlore.dev>
In-Reply-To: <59772@nixpkgs.nixlore.dev>
References: <59772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59772#issuecomment-484173289
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like https://gitlab.gnome.org/GNOME/tracker/issues/40. We should probably update tracker to 2.1.8, which contains [the fix](https://gitlab.gnome.org/GNOME/tracker/commit/fedb4d58557a5d34ab3fdd7869a05bd87aff7193).
