From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm3.9: Remove -DCMAKE_BUILD_TYPE=Release flags
Date: Sat, 01 Oct 2016 17:53:02 +0000
Message-ID: <19131.c250926632@nixpkgs.nixlore.dev>
In-Reply-To: <19131@nixpkgs.nixlore.dev>
References: <19131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19131#issuecomment-250926632
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good to me

I think it should be merged into staging as it affects clang and thus causes mass darwin rebuild.
