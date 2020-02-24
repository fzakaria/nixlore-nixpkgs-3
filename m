From: "dsg22" <dsg22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] transmission: Configurable download directory permissions
Date: Mon, 24 Feb 2020 06:35:31 +0000
Message-ID: <70542.c590184653@nixpkgs.nixlore.dev>
In-Reply-To: <70542@nixpkgs.nixlore.dev>
References: <70542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70542#issuecomment-590184653
X-GitHub-Login: dsg22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are already two pull requests open to fix the issue caused by this PR:
https://github.com/NixOS/nixpkgs/pull/76552
https://github.com/NixOS/nixpkgs/pull/78113

I agree though that setting perms on every start is suboptimal.
