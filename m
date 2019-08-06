From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: openjdk: 11.0.2 -> 12
Date: Tue, 06 Aug 2019 14:28:16 +0000
Message-ID: <58602.c518693814@nixpkgs.nixlore.dev>
In-Reply-To: <58602@nixpkgs.nixlore.dev>
References: <58602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58602#issuecomment-518693814
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@volth The build works on ofborg as well (it hits the point where you got the error before the timeout).  I'll merge it, let's see what hydra says.  Even if it fails, it shouldn't break anything since nothing depends on openjdk12 yet.
