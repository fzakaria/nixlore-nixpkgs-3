From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] autojump: rework
Date: Wed, 26 Sep 2018 08:14:33 +0000
Message-ID: <40725.c424626706@nixpkgs.nixlore.dev>
In-Reply-To: <40725@nixpkgs.nixlore.dev>
References: <40725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40725#issuecomment-424626706
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The best option imo would be to have autojump.bash loaded automatically when programs.autojump.enable is set (and the same should apply to zsh - this would even remove the need for the oh-my-zsh autojump plugin). **Done** in #47334.
