From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kirigami: add pre-release v2
Date: Fri, 30 Dec 2016 22:17:51 +0000
Message-ID: <21511.c269828688@nixpkgs.nixlore.dev>
In-Reply-To: <21511@nixpkgs.nixlore.dev>
References: <21511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21511#issuecomment-269828688
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `kirigami_2` line in the `all-packages.nix` should probably say `inherit (qt57) qtbase …;` inside the `{}`
