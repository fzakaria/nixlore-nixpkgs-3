From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] firefox: extend compile flag "--enable-lto=cross" with parameter "full"
Date: Wed, 16 Dec 2026 09:34:11 +0000
Message-ID: <366901.c7765899783@nixpkgs.nixlore.dev>
In-Reply-To: <366901@nixpkgs.nixlore.dev>
References: <366901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/366901#issuecomment-7765899783
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With my nixos.org infra hat on, I'd really love to have cheaper buildMozillaMach on aarch64-linux (we build many variants on every nixpkgs branch).  I suspect it would have a visible impact on delivery of our channels.
