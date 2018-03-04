From: "yesbox" <yesbox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] flexget: 2.10.82 -> 2.12.8
Date: Sun, 04 Mar 2018 19:33:06 +0000
Message-ID: <35557.c370256662@nixpkgs.nixlore.dev>
In-Reply-To: <35557@nixpkgs.nixlore.dev>
References: <35557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35557#issuecomment-370256662
X-GitHub-Login: yesbox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

requirements.txt is generated from requirements.in which has fewer constraints and hopefully only direct dependencies. Would "mv requirements.in requirements.txt" before building be useful?

Flexget developers made this change due to dependency issues of their own: Flexget/Flexget#1867
