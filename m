From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "xterm: Enable DEC Locator Mode"
Date: Sun, 24 Jul 2016 17:38:27 +0000
Message-ID: <17234.c234790644@nixpkgs.nixlore.dev>
In-Reply-To: <17234@nixpkgs.nixlore.dev>
References: <17234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17234#issuecomment-234790644
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer can we please leave the default on for now for dec-locator, with an option to turn it off? at least until it is reproduced in a simpler configuration? The bug seems to be tickled only in the specific setup (including vimrc, xterm launching etc). The `dec-locator` mode is really useful and it would be a shame to disable it by default.
