From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] home-assistant: 0.91.4 -> 0.92.2
Date: Thu, 25 Apr 2019 21:27:56 +0000
Message-ID: <60217.c486844382@nixpkgs.nixlore.dev>
In-Reply-To: <60217@nixpkgs.nixlore.dev>
References: <60217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60217#issuecomment-486844382
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks transifex-client, which requires `python-slugify<3.0.0`.

Sigh, that damn package. It probably doesn't require that really. It has made lots of absurd claims in the past. I'll look into this tomorrow at work (in about 8-9 hours or so). I already patch the package to get rid of some of the absurd claims of required versions of deps. But yeah, I need it so I'll fix it somehow.
