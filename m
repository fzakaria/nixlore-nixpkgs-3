From: "mdaiter" <mdaiter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencv3: added CUDA 8.0 specific patches
Date: Wed, 23 Nov 2016 16:47:31 +0000
Message-ID: <20631.c262569080@nixpkgs.nixlore.dev>
In-Reply-To: <20631@nixpkgs.nixlore.dev>
References: <20631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20631#issuecomment-262569080
X-GitHub-Login: mdaiter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bjornfor for now, I'm going to apply a specific commit patch file. Is that alright? It solves the problem reasonably (allows building up to 6.0, not 6.1, but as long as the major number is the same, we should be fine for building for Pascal and Maxwell architecture)
