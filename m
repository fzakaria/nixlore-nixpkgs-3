From: "jpierre03" <jpierre03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Harden ssh config defaults and remove old host key support
Date: Fri, 05 Jan 2018 20:37:17 +0000
Message-ID: <31763.c355659118@nixpkgs.nixlore.dev>
In-Reply-To: <31763@nixpkgs.nixlore.dev>
References: <31763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31763#issuecomment-355659118
X-GitHub-Login: jpierre03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jeaye thanks.
A similar ssh client configuration can be acheived  https://github.com/NixOS/nixpkgs/issues/20161#issuecomment-274335279 and overriden if necessary with  `$HOME/.ssh/config` directives.
