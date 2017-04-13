From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] pinentry_mac: use xcbuild
Date: Thu, 13 Apr 2017 01:41:34 +0000
Message-ID: <24838.c293753419@nixpkgs.nixlore.dev>
In-Reply-To: <24838@nixpkgs.nixlore.dev>
References: <24838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24838#issuecomment-293753419
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, is converting xib files to nib files the only thing builds generally need to do? I've done a lot of reverse engineering and we could probably revive https://github.com/davidquesada/ibtool without much effort.
