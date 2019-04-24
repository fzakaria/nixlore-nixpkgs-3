From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It's not clear how to enable core dumps
Date: Wed, 24 Apr 2019 04:17:49 +0000
Message-ID: <60088.c486061371@nixpkgs.nixlore.dev>
In-Reply-To: <60088@nixpkgs.nixlore.dev>
References: <60088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60088#issuecomment-486061371
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The option was always sufficient for me.

Same here. And running ```coredumpctl``` should list all dumps even those you don't have access to inspect without sudo.
