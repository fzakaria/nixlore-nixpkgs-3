From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: add warning if work fail2ban without firewall
Date: Wed, 18 Mar 2020 12:45:52 +0000
Message-ID: <82801.c600602372@nixpkgs.nixlore.dev>
In-Reply-To: <82801@nixpkgs.nixlore.dev>
References: <82801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82801#issuecomment-600602372
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my opinion, it looks ready to merge. 

Only *minor* wish would be to use [`lib.any`](https://github.com/NixOS/nixpkgs/blob/master/lib/lists.nix#L214) in the condition, as that is a bit more flexible in the future (as it allows adding other possibilities with less boilerplate).
