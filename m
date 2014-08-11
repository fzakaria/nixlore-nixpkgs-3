From: "sheijk" <sheijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvm and clang conflict
Date: Mon, 11 Aug 2014 00:35:39 +0000
Message-ID: <3530.c51732667@nixpkgs.nixlore.dev>
In-Reply-To: <3530@nixpkgs.nixlore.dev>
References: <3530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3530#issuecomment-51732667
X-GitHub-Login: sheijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Issue #2040 might have introduced this. As far as I understand the change it will result in some LLVM libraries getting copied/linked into the clang package.
