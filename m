From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Fri, 16 Nov 2018 20:14:22 +0000
Message-ID: <47334.c439513818@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#issuecomment-439513818
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ideally these things wouldn't need a module at all. What happens when you just put ```autojump``` into systemPackages? Don't the bash/zsh hooks pick things up. Ideally we could make that process better without needing to introduce an option.
