From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nano: add nix syntax hightlight, nano module: provide default
Date: Tue, 17 Jan 2017 21:29:13 +0000
Message-ID: <21912.r16827045@nixpkgs.nixlore.dev>
In-Reply-To: <21912@nixpkgs.nixlore.dev>
References: <21912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21912#pullrequestreview-16827045
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@gnidorah 
please remove the `tabstospaces` as it will destroy `Makefiles` for instance. if you fix that last bit i will just merge it. thanks for all your work!
