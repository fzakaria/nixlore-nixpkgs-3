From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: fix users home directory with isNormalUser
Date: Wed, 24 Oct 2018 23:08:57 +0000
Message-ID: <49064.c432858396@nixpkgs.nixlore.dev>
In-Reply-To: <49064@nixpkgs.nixlore.dev>
References: <49064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49064#issuecomment-432858396
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's run some NixOS tests that use users:
@GrahamcOfBorg test opensmtpd ecryptfs
