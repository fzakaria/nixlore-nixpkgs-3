From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eclipse: cleanup (#19723)
Date: Thu, 20 Oct 2016 19:36:34 +0000
Message-ID: <19728.c255206193@nixpkgs.nixlore.dev>
In-Reply-To: <19728@nixpkgs.nixlore.dev>
References: <19728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19728#issuecomment-255206193
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would keep `cpp-37`, `cpp-latest` (create from 46), `modeling` (latest), `platform` (latest), `scala-sdk` (and update to Scala IDE 4.4.1), `sdk-37` and `sdk-latest` (from 46).

The rest of them should be fine to remove. I would keep the latest 3.x versions to ensure somebody using legacy software does not get bitten by 4.x.

Remove JDT, clearly nobody is using it.
