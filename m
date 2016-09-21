From: "winksaville" <winksaville@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update vim_configurable to vim 8.0005
Date: Wed, 21 Sep 2016 22:12:42 +0000
Message-ID: <18801.c248758402@nixpkgs.nixlore.dev>
In-Reply-To: <18801@nixpkgs.nixlore.dev>
References: <18801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18801#issuecomment-248758402
X-GitHub-Login: winksaville
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@groxxda, I think I understand `or`, I see from [here](https://nixos.org/nix/manual/#idm140737318164656) its a set operator that defines a default if the Set on the LHS yields an "empty" result or an "error", please correct me if I'm wrong.

@LnL7 please test and let me know if you'd like me to do anything else or if it needs a more sophisticated change I can certainly close this pull request and a proper one can be supplied.
