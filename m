From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mailcatcher: init at 0.6.5
Date: Mon, 03 Jul 2017 08:54:46 +0000
Message-ID: <27024.c312588526@nixpkgs.nixlore.dev>
In-Reply-To: <27024@nixpkgs.nixlore.dev>
References: <27024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27024#issuecomment-312588526
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are valid use cases for having a `bundle` wrapper in `bundlerEnv`. One improvement, that could be done, is to have a dedicated `bin` output, where only new created scripts are moved to, while `bundle` remains in `$out`.
