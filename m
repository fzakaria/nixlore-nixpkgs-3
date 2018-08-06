From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Mon, 06 Aug 2018 17:43:33 +0000
Message-ID: <23590.c410791248@nixpkgs.nixlore.dev>
In-Reply-To: <23590@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#issuecomment-410791248
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, https://github.com/NixOS/nixpkgs/pull/22096#issuecomment-274822656 in https://github.com/NixOS/nixpkgs/pull/22096 suggests the same. Reading that discussion I see nothing that prevents putting such a check near nix version check on top of `nixpkgs` evaluation like @edolstra suggested.
