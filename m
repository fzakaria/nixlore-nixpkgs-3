From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gimpPlugins.gmic: 1.6.5.0 -> 1.7.8
Date: Thu, 09 Feb 2017 05:28:01 +0000
Message-ID: <22580.c278551071@nixpkgs.nixlore.dev>
In-Reply-To: <22580@nixpkgs.nixlore.dev>
References: <22580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22580#issuecomment-278551071
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the source of this plugin and of the standalone `gmic` should be shared. You can just `inherit (pkgs.gmic) src` (and do the same for the `name` attribute).

BTW, 1.7.9 is out.
