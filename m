From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/96] webkitgtk: 2.4.6 -> 2.6.0
Date: Wed, 15 Oct 2014 08:33:01 +0000
Message-ID: <4433.c59173688@nixpkgs.nixlore.dev>
In-Reply-To: <4433@nixpkgs.nixlore.dev>
References: <4433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4433#issuecomment-59173688
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

version 2.6.1 is preferred, it's a bugfix release.
sadly, nothing seem work with the new webkit, they bump version from 3.0 to 4.0.
eg: `pkg-config --cflags webkit2gtk-4.0.pc`
