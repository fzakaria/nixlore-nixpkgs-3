From: "aycanirican" <aycanirican@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hydra-module: add cfg.package to hydra-evaluator path
Date: Mon, 28 Nov 2016 14:56:52 +0000
Message-ID: <20769.c263291790@nixpkgs.nixlore.dev>
In-Reply-To: <20769@nixpkgs.nixlore.dev>
References: <20769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20769#issuecomment-263291790
X-GitHub-Login: aycanirican
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it is trying to execute hydra-eval-jobset and I think it is not possible to extend or override hydra-evaluator.service's PATH.
