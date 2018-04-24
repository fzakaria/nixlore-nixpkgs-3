From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: Make pthread optional, remove unstable
Date: Tue, 24 Apr 2018 15:04:14 +0000
Message-ID: <39377.c383966642@nixpkgs.nixlore.dev>
In-Reply-To: <39377@nixpkgs.nixlore.dev>
References: <39377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39377#issuecomment-383966642
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks good! If you're not already, make sure you are checking Hydra jobs. This has much more extensive testing than done in PRs and occasionally we will pick up an unexpected failure:

https://hydra.nixos.org/jobset/nixos/trunk-combined
