From: "calvinchengx" <calvinchengx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] temporary directory for `$HOME` is required for stack to compile
Date: Thu, 25 Jun 2015 08:59:03 +0000
Message-ID: <8497.c115171361@nixpkgs.nixlore.dev>
In-Reply-To: <8497@nixpkgs.nixlore.dev>
References: <8497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8497#issuecomment-115171361
X-GitHub-Login: calvinchengx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, I see. So, I have to declare `stack` in `haskell-modules/configuration-common` and apply my preconfigure. Got it. Will make a new pull request.
