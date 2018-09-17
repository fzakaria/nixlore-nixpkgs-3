From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: It takes two separate LLVM builds to build mesa
Date: Mon, 17 Sep 2018 04:10:23 +0000
Message-ID: <46768.c421886632@nixpkgs.nixlore.dev>
In-Reply-To: <46768@nixpkgs.nixlore.dev>
References: <46768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46768#issuecomment-421886632
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So this was reworked in https://github.com/NixOS/nixpkgs/pull/45635 to avoid the old Darwin specific stuff. I'm hoping this isn't causing any specific issue but it's definitely possible it could be related.
