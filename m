From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tortoisehg: 3.7.1 -> 3.7.3, refactor
Date: Fri, 22 Apr 2016 13:54:15 +0000
Message-ID: <14892.c213438418@nixpkgs.nixlore.dev>
In-Reply-To: <14892@nixpkgs.nixlore.dev>
References: <14892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14892#issuecomment-213438418
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, this fix or in #13523 should go to `nixos-16.03` channel, because it has mercurial 3.7.3 and tortoisehg 3.6, a broken setup for tortoisehg. Didn't test though...
