From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chroot-env: simplify, clean directories structure
Date: Mon, 12 Oct 2015 14:32:56 +0000
Message-ID: <10320.c147414316@nixpkgs.nixlore.dev>
In-Reply-To: <10320@nixpkgs.nixlore.dev>
References: <10320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10320#issuecomment-147414316
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've restored `pkgs` option and also added `multiBuild` option which allows you to force 64-bit only environments.
