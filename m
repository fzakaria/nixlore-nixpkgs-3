From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Enable HSTS when forceSSL is on
Date: Sun, 18 Jun 2017 17:03:42 +0000
Message-ID: <26681.c309289770@nixpkgs.nixlore.dev>
In-Reply-To: <26681@nixpkgs.nixlore.dev>
References: <26681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26681#issuecomment-309289770
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The only option I think is feasible to create a separate option to enable HSTS and maybe make max-age and includeSubDomains configurable.

Ok, in this case I’ll add a separate option and mention it in the documentation for `forceSSL`.
