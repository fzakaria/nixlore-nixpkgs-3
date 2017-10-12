From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] electrum: add support for LedgerHQ hardware wallet
Date: Thu, 12 Oct 2017 16:01:38 +0000
Message-ID: <30347.c336183824@nixpkgs.nixlore.dev>
In-Reply-To: <30347@nixpkgs.nixlore.dev>
References: <30347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30347#issuecomment-336183824
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is it necessary to add this plugin for each electrum-instance even if the majority won't use it? I feel quite uncomfortable to add unnecessary plugins in a Bitcoin-client.
Perhaps you can disable it by default and let the user enable it by overriding a list of additional plugins?
