From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] certbot: 0.31.0 -> ... -> 0.35.0
Date: Thu, 05 Sep 2019 01:37:54 +0000
Message-ID: <61203.c528158346@nixpkgs.nixlore.dev>
In-Reply-To: <61203@nixpkgs.nixlore.dev>
References: <61203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61203#issuecomment-528158346
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut I've checked again and it appears that when I run the executable from `nix-review` I get the same error as you, but if I checkout the PR and rebase on master then running the executable is fine. Can you confirm if running `certbot` from a checkout works or not please?
