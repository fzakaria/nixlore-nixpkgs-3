From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Conflicting definitions for programs.ssh.askPassword in plasma5 and seahorse
Date: Wed, 26 Feb 2020 21:37:45 +0000
Message-ID: <75867.c591657122@nixpkgs.nixlore.dev>
In-Reply-To: <75867@nixpkgs.nixlore.dev>
References: <75867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75867#issuecomment-591657122
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @knedlsepp This means, default, you can't evaluate using both gnome3 and plasma5?

That's correct. I haven't tried the actual minimal example, but disabling either plasma5 or gnome3 would also make it evaluate, so I'm guessing it's the same issue as the OP describes.
