From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mosh: upstream patch to fix w/newer clang/libcxx (c++17)
Date: Mon, 29 Apr 2019 22:14:38 +0000
Message-ID: <60419.c487762981@nixpkgs.nixlore.dev>
In-Reply-To: <60419@nixpkgs.nixlore.dev>
References: <60419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60419#issuecomment-487762981
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Awesome! This is definitely useful. There's also a patch for libjack2 available that should work:

https://github.com/jackaudio/jack2/commit/d851fada460d42508a6f82b19867f63853062583
