From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] giac-with-xcas: fix build
Date: Mon, 25 Nov 2019 20:37:17 +0000
Message-ID: <74068.c558329482@nixpkgs.nixlore.dev>
In-Reply-To: <74068@nixpkgs.nixlore.dev>
References: <74068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74068#issuecomment-558329482
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> darwin failure seems to be with clang, going to disable darwin as it's likely an upstream issue.

Oh I had not seen this comment. Does it build with `enableGui = false` ? That's important for sage.
I'm fine with disabling the gui on darwin, as I can't test on darwin and there is no other maintainer/dependency for xcas.
