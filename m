From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: What is the difference with install nixpkgs.xxx and nixpkgs.haskellPackages.xxx
Date: Tue, 19 May 2020 05:53:41 +0000
Message-ID: <88042.c630597256@nixpkgs.nixlore.dev>
In-Reply-To: <88042@nixpkgs.nixlore.dev>
References: <88042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88042#issuecomment-630597256
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks to me like another bug introduced by https://github.com/NixOS/nixpkgs/pull/78738 (and partly fixed in #87881).

@Infinisil has described an approach that should fix this, https://github.com/NixOS/nixpkgs/pull/84985#pullrequestreview-405946347, although it hasn't been implemented yet.

Ping @peti and @roberth as well.
