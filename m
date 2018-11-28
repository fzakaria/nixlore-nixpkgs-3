From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross compilation: xxx-config binaries
Date: Wed, 28 Nov 2018 13:42:36 +0000
Message-ID: <51176.c442450703@nixpkgs.nixlore.dev>
In-Reply-To: <51176@nixpkgs.nixlore.dev>
References: <51176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51176#issuecomment-442450703
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another hack: just replace xxx-config with our own script that just calls pkg-config, and include pkg-config files in the packages?
