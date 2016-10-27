From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't find Firefox in GNOME on Fedora
Date: Thu, 27 Oct 2016 20:21:57 +0000
Message-ID: <19934.c256757880@nixpkgs.nixlore.dev>
In-Reply-To: <19934@nixpkgs.nixlore.dev>
References: <19934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19934#issuecomment-256757880
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I expect this is about `$XDG_DATA_DIRS` environment variable missing `${HOME}/.nix-profile/share`.
