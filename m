From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd: fix interaction with dovecot-2.3.1
Date: Sun, 17 Jun 2018 20:42:40 +0000
Message-ID: <42139.c397905204@nixpkgs.nixlore.dev>
In-Reply-To: <42139@nixpkgs.nixlore.dev>
References: <42139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42139#issuecomment-397905204
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @obadz @rickynils 

For the backport to 18.03, I wonder whether it's best to also backport the 6.0.3p1 update, as it appears to [not introduce any backward-incompatibility](https://www.opensmtpd.org/announces/release-6.0.3.txt), and the patch doesn't apply cleanly on 6.0.2p1 (even though it would most likely be easily adapted)
