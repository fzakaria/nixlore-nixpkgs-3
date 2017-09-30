From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] giac, xcas: init at 1.4.9
Date: Sat, 30 Sep 2017 22:21:37 +0000
Message-ID: <29947.c333339794@nixpkgs.nixlore.dev>
In-Reply-To: <29947@nixpkgs.nixlore.dev>
References: <29947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29947#issuecomment-333339794
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I did the same. I may have misread the output :°
To work around sandboxing I use nix-shell --pure --run "genericBuild" in a temp dir.
