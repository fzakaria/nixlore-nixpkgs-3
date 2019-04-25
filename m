From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nzbget: cfg.configFile/cfg.dataDir owned by cfg.user/cfg.group
Date: Thu, 25 Apr 2019 23:19:14 +0000
Message-ID: <58928.c486871374@nixpkgs.nixlore.dev>
In-Reply-To: <58928@nixpkgs.nixlore.dev>
References: <58928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58928#issuecomment-486871374
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cmacrae oops! I completely forgot about this PR the other day when I happened to notice the nzbget service is broken in 19.03. I ended up fixing it with @flokli in https://github.com/NixOS/nixpkgs/pull/60019.
