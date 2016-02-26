From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lightdm: allow `dm-tool lock` to work properly
Date: Fri, 26 Feb 2016 11:19:08 +0000
Message-ID: <11686.c189227482@nixpkgs.nixlore.dev>
In-Reply-To: <11686@nixpkgs.nixlore.dev>
References: <11686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11686#issuecomment-189227482
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@philandstuff do you mind rebasing on top of master ?

There is just one thing that needs to be fixed: $@ needs to be quoted for shell expansion to work properly. So `"$@"` instead of just `$@`
