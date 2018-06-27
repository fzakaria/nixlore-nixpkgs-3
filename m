From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amarok: 2.8.91-20170228 -> 2.9.0-20180618
Date: Wed, 27 Jun 2018 13:15:46 +0000
Message-ID: <42639.c400667268@nixpkgs.nixlore.dev>
In-Reply-To: <42639@nixpkgs.nixlore.dev>
References: <42639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42639#issuecomment-400667268
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ```aarch64``` failure is due to ```qtwebengine``` not being in the cache and timing out during building so it's not an amarok issue.
