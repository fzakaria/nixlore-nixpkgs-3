From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Style and shellchecks
Date: Sun, 28 Feb 2016 14:14:28 +0000
Message-ID: <13543.c189881563@nixpkgs.nixlore.dev>
In-Reply-To: <13543@nixpkgs.nixlore.dev>
References: <13543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13543#issuecomment-189881563
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Usually I treat the empty variable as unset. Otherwise it becomes hard to run bash scripts with `set -u`.
