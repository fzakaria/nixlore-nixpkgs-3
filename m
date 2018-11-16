From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] autojump: new program.autojump.enable flag to automatically load autojump
Date: Fri, 16 Nov 2018 21:53:11 +0000
Message-ID: <47334.c439540732@nixpkgs.nixlore.dev>
In-Reply-To: <47334@nixpkgs.nixlore.dev>
References: <47334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47334#issuecomment-439540732
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthewbauer, I thought so too, but according to discussion on #40725, apparently not.

It seems to me it might be preferable to address the root of the problem, at the bash/zsh level, rather than introduce modules like this one. But since I've not reproduced the problem myself, I'm not sure how to approach it.
