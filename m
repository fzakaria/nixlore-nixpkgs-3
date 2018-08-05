From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vim appears no longer to be built with GUI
Date: Sun, 05 Aug 2018 10:24:06 +0000
Message-ID: <44440.c410510603@nixpkgs.nixlore.dev>
In-Reply-To: <44440@nixpkgs.nixlore.dev>
References: <44440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44440#issuecomment-410510603
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, having a vim huge is a good idea in my opinion, and @FRidh implied that `vim_configurable` was not supposed to change too much this time. Next step is probably some choice for the default size, and doing something about `vimNoX` (should it be built from an old fork?) and moving some costlier options to `vimHugeX` proper. I am not going to use a non-huge vim anyway, though…
