From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] smpeg: fix build by linking against libX11 explicitly
Date: Mon, 21 Jan 2019 12:52:21 +0000
Message-ID: <54408.r194585561@nixpkgs.nixlore.dev>
In-Reply-To: <54408@nixpkgs.nixlore.dev>
References: <54408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54408#pullrequestreview-194585561
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Probably «caused» by https://github.com/NixOS/nixpkgs/pull/51767. The `-lX11` was provided by SDL's .la files before. (this only affects staging-next for now, but just as well to push it to master).

Reviewed-by: hedning <hedning@users.noreply.github.com>
