From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/vte: ensure bash vte snippet appears first
Date: Fri, 23 Aug 2019 14:31:35 +0000
Message-ID: <67351.c524337893@nixpkgs.nixlore.dev>
In-Reply-To: <67351@nixpkgs.nixlore.dev>
References: <67351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67351#issuecomment-524337893
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What if we used `environment.etc."profile.d/vte.sh"` as originally proposed? Would not that behave as expected?
