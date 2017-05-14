From: "yacinehmito" <yacinehmito@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Make zshrc more predictable
Date: Sun, 14 May 2017 20:06:39 +0000
Message-ID: <25648.c301336361@nixpkgs.nixlore.dev>
In-Reply-To: <25648@nixpkgs.nixlore.dev>
References: <25648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25648#issuecomment-301336361
X-GitHub-Login: yacinehmito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just reproduced your testing environment and if I execute `echo $ZSH_THEME` I get `lambda-mod`, although it's true that the prompt doesn't look anything like the lambda theme.

I will investigate.

(Btw, I'm experiencing for the first time the sheer awesomeness of the sharing capabilities of NixOS. I just copy-pasted a configuration and here I am with a bug reproduced. This is insane.)
