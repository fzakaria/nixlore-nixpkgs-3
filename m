From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Keras 2.3.1 backport to 19.09
Date: Mon, 30 Mar 2020 19:45:56 +0000
Message-ID: <77040.c606207095@nixpkgs.nixlore.dev>
In-Reply-To: <77040@nixpkgs.nixlore.dev>
References: <77040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77040#issuecomment-606207095
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 20.03 should be coming out very soon. I think we could merge this, but I have one concern: it is whether with this bump we might break something unrelated to the multi-gpu backend.
