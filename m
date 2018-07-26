From: "asymmetric" <asymmetric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMaven: Check for authenticated attribute
Date: Thu, 26 Jul 2018 11:40:48 +0000
Message-ID: <44091.c408068916@nixpkgs.nixlore.dev>
In-Reply-To: <44091@nixpkgs.nixlore.dev>
References: <44091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44091#issuecomment-408068916
X-GitHub-Login: asymmetric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So in some sense it's yet another reason to use the `-Dmaven.repo.local=$(mktemp -d -t maven)` work-around proposed at NixOS/mvn2nix-maven-plugin#5, I guess?

Does it work for you though? I've just tried it on the K repo and it didn't.
