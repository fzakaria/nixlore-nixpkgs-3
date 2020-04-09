From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome-boxes: unable to use ISO installation media
Date: Thu, 09 Apr 2020 08:56:14 +0000
Message-ID: <84637.c611415181@nixpkgs.nixlore.dev>
In-Reply-To: <84637@nixpkgs.nixlore.dev>
References: <84637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84637#issuecomment-611415181
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@pbogdan I propose filing a PR bumping libvirt nevertheless. The nix changes required to do the bump should be minimal, you'll provide an easy way for others to test it, and get back feedback about potential breakages.
