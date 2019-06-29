From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sslsplit: init at 0.5.5
Date: Sat, 29 Jun 2019 21:16:44 +0000
Message-ID: <63922.r256050624@nixpkgs.nixlore.dev>
In-Reply-To: <63922@nixpkgs.nixlore.dev>
References: <63922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63922#pullrequestreview-256050624
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Welcome to nixpkgs :)

Beside the inline comments, the package builds fine and the binaries are working as expected. However, the sample configuration file ``sslsplit.conf.sample`` is in the root of the package, should be probably moved to ``doc``.
