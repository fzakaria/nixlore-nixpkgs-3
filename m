From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vimPlugins.clang_complete: fix path to libclang.so
Date: Sat, 20 Oct 2018 18:08:05 +0000
Message-ID: <48750.c431605327@nixpkgs.nixlore.dev>
In-Reply-To: <48750@nixpkgs.nixlore.dev>
References: <48750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48750#issuecomment-431605327
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ack :+1: 
The thing is, in 18.09 the `additional-nix-code` stuff is still used to generate the vim plugins expression, so a simple backport won't be possible, I'll file a second patch for this tonight (or tomorrow,let's see)
