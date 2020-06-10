From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/mysql: enable sandbox mode
Date: Wed, 10 Jun 2020 10:42:30 +0000
Message-ID: <87833.c641918292@nixpkgs.nixlore.dev>
In-Reply-To: <87833@nixpkgs.nixlore.dev>
References: <87833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87833#issuecomment-641918292
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It also occurred to me that while we are doing a good job with release notes maybe we should write a section in the NixOS manual about `systemd` hardening in general. I have had to explain to a coworker why some of their code stopped working when they upgraded to Debian 9 - it was because of some `systemd` hardening that never used to exist. For people new(er) to `systemd` it can be fairly frustrating and confusing initially.
