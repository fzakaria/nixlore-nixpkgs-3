From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boot tests: fix globbing in qemu configuration
Date: Mon, 22 Jul 2019 11:45:22 +0000
Message-ID: <65214.c513757767@nixpkgs.nixlore.dev>
In-Reply-To: <65214@nixpkgs.nixlore.dev>
References: <65214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65214#issuecomment-513757767
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In the end I removed all globbing and use an attribute instead, which seems the best solution to me. Closing this, thanks!
