From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffsend: init at 0.2.36
Date: Sun, 17 Mar 2019 22:14:48 +0000
Message-ID: <57776.c473720475@nixpkgs.nixlore.dev>
In-Reply-To: <57776@nixpkgs.nixlore.dev>
References: <57776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57776#issuecomment-473720475
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me the dependency on `openssl` is unrelated to the build failure, because it's failing when trying to start the build, not failing because `ffsend` uses `openssl`.
