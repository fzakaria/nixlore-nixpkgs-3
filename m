From: "Hythera" <Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdePackages.taglib: 2.2.1 -> 2.3.2
Date: Fri, 25 Dec 2026 14:51:14 +0000
Message-ID: <519041.c8069158309@nixpkgs.nixlore.dev>
In-Reply-To: <519041@nixpkgs.nixlore.dev>
References: <519041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519041#issuecomment-8069158309
X-GitHub-Login: Hythera
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225145114.lpFixwygK4D8k9PC4QMfM_3U840obFqSSV1DZkErg1A@z>

This broke `python3Packges.pytaglib`, raised #607237. I think this had happened already, maybe we should add it to passthru.tests.
