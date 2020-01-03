From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Flatpak TLS/SSL (gnutls) problem?
Date: Fri, 03 Jan 2020 21:20:25 +0000
Message-ID: <76884.c570701590@nixpkgs.nixlore.dev>
In-Reply-To: <76884@nixpkgs.nixlore.dev>
References: <76884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76884#issuecomment-570701590
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You may also want to try unsetting XDG_DATA_DIRS, LD_LIBRARY_PATH, or GIO_EXTRA_MODULES.
