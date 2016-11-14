From: "lsix" <lsix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] django_1_5: remove
Date: Mon, 14 Nov 2016 08:29:37 +0000
Message-ID: <20195.r8352946@nixpkgs.nixlore.dev>
In-Reply-To: <20195@nixpkgs.nixlore.dev>
References: <20195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20195#pullrequestreview-8352946
X-GitHub-Login: lsix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Hi, thanks for the PR.

Could it be possible to:
- explicitly keep `django` as a [propagated] build input of `graphite_web`,
- separate the work in one commit for each affected derivation?

With that, it will be OK for me.
