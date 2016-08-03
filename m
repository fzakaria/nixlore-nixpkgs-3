From: "dsferruzza" <dsferruzza@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "TOS hash mismatch" when using acme / simp_le / letsencrypt
Date: Wed, 03 Aug 2016 12:50:39 +0000
Message-ID: <17455.c237228063@nixpkgs.nixlore.dev>
In-Reply-To: <17455@nixpkgs.nixlore.dev>
References: <17455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17455#issuecomment-237228063
X-GitHub-Login: dsferruzza
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi!

Even if the new configuration option to set the TOSH hash would only appear in `16.09` (makes sense, it's a new feature), is the hash fix (1cd2ac8) going to reach `16.03`?
It doesn't seem to be there for now: https://github.com/NixOS/nixpkgs/blob/release-16.03/pkgs/tools/admin/simp_le/default.nix
