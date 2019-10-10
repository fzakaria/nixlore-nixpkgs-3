From: "vvs-" <vvs-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hibernate acts the same as shut down
Date: Thu, 10 Oct 2019 21:18:05 +0000
Message-ID: <70548.c540802207@nixpkgs.nixlore.dev>
In-Reply-To: <70548@nixpkgs.nixlore.dev>
References: <70548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70548#issuecomment-540802207
X-GitHub-Login: vvs-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Congrats. Then your bug is different from mine because according to my log above my swap _was_ used to restore hibernated image but the data were corrupt.

BTW, while testing you could use `resume=/dev/sda2` on a kernel command line even without specifying it explicitly in `configuration.nix`. This won't persist, though.
