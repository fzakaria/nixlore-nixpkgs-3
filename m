From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/duosec: replace insecure skey option with secure secretKeyFile option
Date: Mon, 23 Mar 2020 00:44:39 +0000
Message-ID: <78938.c602308395@nixpkgs.nixlore.dev>
In-Reply-To: <78938@nixpkgs.nixlore.dev>
References: <78938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78938#issuecomment-602308395
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Summary:
- I've done some final testing, all good :+1: 
- While storing a secret under `/etc/duo` with restricted permissions isn't perfect, it sure is better than storing a secret under `/nix/store` which is word readable
- Existing user @sdier has no problems

So merge it is.
