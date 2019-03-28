From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/upower: remove package option
Date: Thu, 28 Mar 2019 00:29:49 +0000
Message-ID: <58455.c477397097@nixpkgs.nixlore.dev>
In-Reply-To: <58455@nixpkgs.nixlore.dev>
References: <58455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58455#issuecomment-477397097
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're going to remove an option you should use `mkRemovedOptionModule` too.
