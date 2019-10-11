From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meshlab fails on debian with nix
Date: Fri, 11 Oct 2019 12:07:47 +0000
Message-ID: <34894.c541037136@nixpkgs.nixlore.dev>
In-Reply-To: <34894@nixpkgs.nixlore.dev>
References: <34894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34894#issuecomment-541037136
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@michelk @tbenst [nixGL](https://github.com/guibou/nixGL) as a workaround. I [managed to run meshlab](https://github.com/NixOS/nixpkgs/pull/70937#issuecomment-541036241) on my Ubuntu 18.04 on my Intel-only Thinkpad:

`nixGLIntel meshlab`
