From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vixie cron email not accepted by gmail
Date: Fri, 17 Oct 2025 02:37:35 +0000
Message-ID: <70562.c3413552045@nixpkgs.nixlore.dev>
In-Reply-To: <70562@nixpkgs.nixlore.dev>
References: <70562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70562#issuecomment-3413552045
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

from some minor experimentation it seems like `cronie` is a suitable drop in replacement for `cron`

the `cron` module would need to be extended to have a `MAILFROM` option though - anyone here motivated to tackle this?
