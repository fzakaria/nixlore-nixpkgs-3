From: "bfortz" <bfortz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Wed, 26 Sep 2018 13:08:35 +0000
Message-ID: <47334.c424708489@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#issuecomment-424708489
X-GitHub-Login: bfortz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Following comments in #40725, programs.autojump.enable now automatically pulls the necessary scripts in bash (tested), zsh (tested) and fish (? @yurrriq could you test, I'm not using fish).
