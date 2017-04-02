From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-cola: 2.8 -> 2.10
Date: Sun, 02 Apr 2017 14:29:09 +0000
Message-ID: <24552.c290989842@nixpkgs.nixlore.dev>
In-Reply-To: <24552@nixpkgs.nixlore.dev>
References: <24552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24552#issuecomment-290989842
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently the problem with Nix's wrapping and `import __future__` was fixed and the hack isn't needed anymore, so removing it is alright. I just tried this PR and it seems to be running fine. Code improved as well, so :+1: for merging.
