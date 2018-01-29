From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: 8.0 -> 8.1, fix sandbox build
Date: Mon, 29 Jan 2018 12:31:17 +0000
Message-ID: <34291.c361231331@nixpkgs.nixlore.dev>
In-Reply-To: <34291@nixpkgs.nixlore.dev>
References: <34291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34291#issuecomment-361231331
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well thats an easy fix, but how did that happen? Can it be that `texlive.combine` somehow breaks sandboxing? I have `xcolor` on my system (but did build with sandbox).
