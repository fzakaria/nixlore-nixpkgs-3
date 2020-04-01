From: "puckipedia" <puckipedia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notmuch: extract optional dependencies
Date: Wed, 01 Apr 2020 23:09:27 +0000
Message-ID: <84008.c607533475@nixpkgs.nixlore.dev>
In-Reply-To: <84008@nixpkgs.nixlore.dev>
References: <84008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84008#issuecomment-607533475
X-GitHub-Login: puckipedia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the standard way of doing optional dependencies is to make them optional in the attrs (so `? null`). For `with-docs` i think using `withDocs` would be more canonical?
