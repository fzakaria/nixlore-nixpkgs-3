From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] git: 2.17.1 -> 2.18.0
Date: Sun, 24 Jun 2018 21:30:53 +0000
Message-ID: <42376.c399789096@nixpkgs.nixlore.dev>
In-Reply-To: <42376@nixpkgs.nixlore.dev>
References: <42376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42376#issuecomment-399789096
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dtzWill this appears to break `fetchgit` in some cases, see https://github.com/NixOS/nixpkgs/pull/41414#issuecomment-399787300

Edit: same error in #42432
