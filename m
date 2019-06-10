From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Update lilypond*
Date: Mon, 10 Jun 2019 16:38:54 +0000
Message-ID: <62937.c500487051@nixpkgs.nixlore.dev>
In-Reply-To: <62937@nixpkgs.nixlore.dev>
References: <62937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62937#issuecomment-500487051
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added it blindly because the logs suggested it, but it looks like it's used when building documentation. http://lilypond.org/doc/v2.19/Documentation/contributor/requirements-for-building-documentation

We could make it optional with the default `null`, if we want.

**Edit**: I've removed  it. Maybe later we should add an argument like `enableDocs` and include `rsync` conditionally.
