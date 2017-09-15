From: "therealpxc" <therealpxc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] haskellPackages.tldr: fix build, add as a top-level package
Date: Fri, 15 Sep 2017 16:54:26 +0000
Message-ID: <29328.c329838492@nixpkgs.nixlore.dev>
In-Reply-To: <29328@nixpkgs.nixlore.dev>
References: <29328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29328#issuecomment-329838492
X-GitHub-Login: therealpxc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for your review! I've fixed it up now.

J/w: besides making the code look better (simpler and more consistent), which is definitely worth something, are there additional benefits of using the `addBuiltTool` function here?
