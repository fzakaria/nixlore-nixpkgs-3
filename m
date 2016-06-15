From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] musl service pack
Date: Wed, 15 Jun 2016 10:33:41 +0000
Message-ID: <16217.c226149966@nixpkgs.nixlore.dev>
In-Reply-To: <16217@nixpkgs.nixlore.dev>
References: <16217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16217#issuecomment-226149966
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So what is the deal with libgcc? Should it be a separate package, or should libgcc_s.so be copied to `${musl}/lib` like in glibc?
(If someone is curious why libgcc_s is needed, this is what I found http://refspecs.linuxbase.org/LSB_4.1.0/LSB-Core-generic/LSB-Core-generic/libgcc-s.html)
