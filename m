From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iterm2: fix build
Date: Fri, 29 Mar 2019 15:30:19 +0000
Message-ID: <58517.c478041282@nixpkgs.nixlore.dev>
In-Reply-To: <58517@nixpkgs.nixlore.dev>
References: <58517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58517#issuecomment-478041282
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this build be fixed on hydra/ofborg (which don't have xcode) by making it use `xcbuild`?
