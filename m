From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: Disable temperamental shutdown_close_pipe test on Aarch32.
Date: Mon, 10 Sep 2018 19:51:27 +0000
Message-ID: <46222.c420038191@nixpkgs.nixlore.dev>
In-Reply-To: <46222@nixpkgs.nixlore.dev>
References: <46222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46222#issuecomment-420038191
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes this is probably harmless to do. It's interesting that it only would happen on aarch32 though? Most likely there is some underlying OS bug that is not closing things properly.
