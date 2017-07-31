From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Removed networking.fqdn option
Date: Mon, 31 Jul 2017 13:28:16 +0000
Message-ID: <27798.c319066930@nixpkgs.nixlore.dev>
In-Reply-To: <27798@nixpkgs.nixlore.dev>
References: <27798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27798#issuecomment-319066930
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this change misses an entry in `rename.nix` which might lead to confusion if a build breaks
