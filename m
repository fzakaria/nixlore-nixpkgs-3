From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rtags: 2.8-p1 -> 2.10
Date: Thu, 01 Jun 2017 00:07:21 +0000
Message-ID: <26280.c305352294@nixpkgs.nixlore.dev>
In-Reply-To: <26280@nixpkgs.nixlore.dev>
References: <26280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26280#issuecomment-305352294
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @Mic92! Can you think of a reason why the sha256 would be different between darwin and Linux? Doing a `stdenv.isDarwin` check on the hash of the source seems worrying, but I can do so if you think that's the way to go.
