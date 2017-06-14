From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rebulk: 0.8.2 -> 0.9.0
Date: Wed, 14 Jun 2017 10:03:10 +0000
Message-ID: <26534.c308385496@nixpkgs.nixlore.dev>
In-Reply-To: <26534@nixpkgs.nixlore.dev>
References: <26534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26534#issuecomment-308385496
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW `flexget` is already broken on master (5fbab5dfb3e), as it depends on `guessit` which does not compile without this patch.

The `flexget` derivation has already some tests disabled caused by the `guessit` upgrade. I don't know (yet) why the tests suite fails...
