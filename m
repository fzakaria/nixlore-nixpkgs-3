From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Sat, 14 Mar 2020 01:21:06 +0000
Message-ID: <81626.c598992190@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-598992190
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since we currently do not have Zstandard support in libarchive (https://github.com/NixOS/nixpkgs/pull/78910), you need to install zstd to be able to open Arch tarballs with file-roller 3.36. Unfortunately, no error is displayed when the dependency is missing: https://gitlab.gnome.org/GNOME/file-roller/issues/77.
