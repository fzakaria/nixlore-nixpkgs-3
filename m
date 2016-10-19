From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_39: fix on darwin
Date: Wed, 19 Oct 2016 15:34:59 +0000
Message-ID: <19674.c254850481@nixpkgs.nixlore.dev>
In-Reply-To: <19674@nixpkgs.nixlore.dev>
References: <19674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19674#issuecomment-254850481
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So it seems like it's all part of the TSAN stuff, which doesn't seem essential or needed for bootstrap. So when/if we get to 3.9, I might make that optional and not use it during bootstrap.
