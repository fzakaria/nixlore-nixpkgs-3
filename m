From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Minor cross nixos fixes
Date: Tue, 07 Aug 2018 15:35:48 +0000
Message-ID: <44621.c411100442@nixpkgs.nixlore.dev>
In-Reply-To: <44621@nixpkgs.nixlore.dev>
References: <44621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44621#issuecomment-411100442
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that NixOS still can't be entirely cross compiled. To do so requires a fix smarter than this dumb thing that I've been using: https://github.com/ElvishJerricco/nixpkgs/commit/cc093102b4c
