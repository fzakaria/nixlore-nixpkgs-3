From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: add `theme` option
Date: Sun, 11 Mar 2018 09:16:24 +0000
Message-ID: <36785.c372100775@nixpkgs.nixlore.dev>
In-Reply-To: <36785@nixpkgs.nixlore.dev>
References: <36785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36785#issuecomment-372100775
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have some minor doubts whether theme is worth having a wrapper in the base package

the `makeWrapper` will only be added as `buildInput` if `theme != null`

> but not the default value of normal-window, for example

Just to get your point right: you'd like to see several more options for `rofi` configurable in the wrapper or am I misunderstanding you?
