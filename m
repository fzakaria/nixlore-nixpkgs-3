From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sphinxsearch: Add support for MySQL & xmlpipe2
Date: Tue, 04 Feb 2020 15:01:50 +0000
Message-ID: <79032.c581951112@nixpkgs.nixlore.dev>
In-Reply-To: <79032@nixpkgs.nixlore.dev>
References: <79032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79032#issuecomment-581951112
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also could you evaluate the changes in closure size as suggested in the OP:

>  Determined the impact on package closure size (by running `nix path-info -h -S $(nix-build --no-out-link -A sphinxsearch)` before and after)
