From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autotrace: mark as insecure
Date: Wed, 01 Nov 2017 04:01:26 +0000
Message-ID: <30988.c340972395@nixpkgs.nixlore.dev>
In-Reply-To: <30988@nixpkgs.nixlore.dev>
References: <30988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30988#issuecomment-340972395
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, thank you for the decision. The problem is that it opens the possibility for the build of this package to silently break in the future, while whether autotrace is considered vulnerable or not depends on its use.
