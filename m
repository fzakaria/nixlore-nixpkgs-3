From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rofi: 1.4.2 -> 1.5.0
Date: Fri, 02 Feb 2018 08:56:56 +0000
Message-ID: <34519.c362525437@nixpkgs.nixlore.dev>
In-Reply-To: <34519@nixpkgs.nixlore.dev>
References: <34519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34519#issuecomment-362525437
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nitpick: The URL is outdated. If you visit the homepage noted in the meta attributes then you will be greeted with a deprecation warning and shortly after that redirected to the GitHub repository.

So far I suspect the reason the (gtk settings) test is failing to be because our sandboxed builders do not have a proper $HOME? I'll try to investigate further soon.
