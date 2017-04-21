From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rustc: 1.15.1 -> 1.16.0, cargo: 1.16.0 -> 1.17.0, bootstrap: 1.14.0 -> 1.15.1
Date: Fri, 21 Apr 2017 18:35:07 +0000
Message-ID: <24141.c296269305@nixpkgs.nixlore.dev>
In-Reply-To: <24141@nixpkgs.nixlore.dev>
References: <24141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24141#issuecomment-296269305
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@grahamc I'm not sure, this will break the entire ecosystem for darwin users and since nixpkgs-unstable is the only channel that hydra builds for darwin this will propagate pretty quickly. Perhaps adding this as `rustc_1_16_0` (like we do for most compilers/languages) and keeping the current as the default to build other packages is a better solution?
