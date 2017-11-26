From: "MikePlayle" <MikePlayle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libamqpcpp: init at 2.7.4
Date: Sun, 26 Nov 2017 14:01:28 +0000
Message-ID: <32073.c347010652@nixpkgs.nixlore.dev>
In-Reply-To: <32073@nixpkgs.nixlore.dev>
References: <32073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32073#issuecomment-347010652
X-GitHub-Login: MikePlayle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Should I try to fix the Darwin build failure? I've looked at the default.nix files for a few other C++ libraries, but none of them seem to include g++ as a dependency explicitly, as far as I can see. Being quite new to Nix I'm not entirely sure how to proceed.
