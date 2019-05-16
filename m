From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/mysql: don't run parts of mysqld.service as root
Date: Thu, 16 May 2019 12:18:25 +0000
Message-ID: <61589.c493043612@nixpkgs.nixlore.dev>
In-Reply-To: <61589@nixpkgs.nixlore.dev>
References: <61589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61589#issuecomment-493043612
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran the `mysql` tests successfully, `mysqlReplication` is broken since December 2018 and reported here: https://github.com/NixOS/nixpkgs/issues/61523
