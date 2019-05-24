From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] addOpenGLRunpath: only apply to ELF files
Date: Fri, 24 May 2019 21:40:59 +0000
Message-ID: <61973.c495795586@nixpkgs.nixlore.dev>
In-Reply-To: <61973@nixpkgs.nixlore.dev>
References: <61973@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61973#issuecomment-495795586
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How come this alone fixes it?

I was assuming the `.so` files don't exist on darwin:

https://github.com/NixOS/nixpkgs/pull/60985/files#diff-9179be247d2ec19fbbf4b85e1ac99692R49
