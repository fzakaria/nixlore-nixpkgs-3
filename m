From: "k0001" <k0001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Thu, 12 Oct 2017 17:09:41 +0000
Message-ID: <30347.c336202954@nixpkgs.nixlore.dev>
In-Reply-To: <30347@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#issuecomment-336202954
X-GitHub-Login: k0001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm fixed.

@geistesk I don't know. An argument can be made in favor of having a fully functional Electrum out of the box. `btchip` doesn't have that many dependencies anyway, so the number of dependencies is presumably not a problem. Without `btchip`, the current situation is that if you try to link a hardware wallet from Electrum it just fails without any useful error message.
