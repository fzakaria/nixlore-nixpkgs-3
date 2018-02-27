From: "sorokin" <sorokin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] a52dec: add -fPIC to CFLAGS
Date: Tue, 27 Feb 2018 20:11:51 +0000
Message-ID: <35895.c369010397@nixpkgs.nixlore.dev>
In-Reply-To: <35895@nixpkgs.nixlore.dev>
References: <35895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35895#issuecomment-369010397
X-GitHub-Login: sorokin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@globin But shouldn't packages be buildable even when hardening is disabled? I mean the reliance on the fact that hardening adds -fPIC seems to be a bit fragile. Isn't it better to specify this explicitly?

BTW, I would say that it is a bad practice to link a static library into a dynamic one. But this is a different issue.
