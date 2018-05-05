From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mariadb: Fix mariadb_config include path.
Date: Sat, 05 May 2018 16:43:05 +0000
Message-ID: <40007.c386818511@nixpkgs.nixlore.dev>
In-Reply-To: <40007@nixpkgs.nixlore.dev>
References: <40007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40007#issuecomment-386818511
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, that's probably unaffected by your patch, and it's just starting from a relative path what makes the difference.
