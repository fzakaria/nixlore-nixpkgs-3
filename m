From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver.libinput: Allow configuration by input type
Date: Wed, 18 Dec 2019 13:36:48 +0000
Message-ID: <75007.c567034057@nixpkgs.nixlore.dev>
In-Reply-To: <75007@nixpkgs.nixlore.dev>
References: <75007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75007#issuecomment-567034057
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@seqizz Yeah, workaround the recent changes by loading `libinput` modules manually: https://github.com/thiagokokada/dotfiles/commit/17057a544dcb8a51e3b9b1ea92c476edd6e2cc46
