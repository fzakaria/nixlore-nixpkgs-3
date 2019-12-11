From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxd service disables AppArmor support because it cannot find apparmor_parser
Date: Wed, 11 Dec 2019 01:25:21 +0000
Message-ID: <56535.c564335212@nixpkgs.nixlore.dev>
In-Reply-To: <56535@nixpkgs.nixlore.dev>
References: <56535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56535#issuecomment-564335212
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was fixed by #50831, it was just never backported to 18.09.
