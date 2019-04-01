From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] browserpass: 2.0.22 -> 3.0.1
Date: Mon, 01 Apr 2019 15:37:32 +0000
Message-ID: <58639.c478630655@nixpkgs.nixlore.dev>
In-Reply-To: <58639@nixpkgs.nixlore.dev>
References: <58639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58639#issuecomment-478630655
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This needs to be backported, because as explained above, browserpass would just start to fail once the browser extension auto-updates. This is a preliminary fix if you will.

Backported to 19.03 in 7e889fe8c81c45faf8c7964cd89eafb1f2cd6ec4 (and parent)
Backported to 18.09 in b7910443a7340574b09fbc7dc949bc67808093c4 (and parent)
