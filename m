From: "j-hao" <j-hao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt59.qtbase: fix darwin build so qtdeclarative can build
Date: Wed, 11 Oct 2017 08:54:34 +0000
Message-ID: <29812.c335742684@nixpkgs.nixlore.dev>
In-Reply-To: <29812@nixpkgs.nixlore.dev>
References: <29812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29812#issuecomment-335742684
X-GitHub-Login: j-hao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 the problem occurred if I use nix-daemon. I have switched to nix-daemon and tested the build. It can now build qt5.full for me. Please check
