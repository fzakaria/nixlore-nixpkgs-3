From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vcsh: test suite failure
Date: Mon, 17 Jul 2017 11:48:57 +0000
Message-ID: <27134.c315733745@nixpkgs.nixlore.dev>
In-Reply-To: <27134@nixpkgs.nixlore.dev>
References: <27134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27134#issuecomment-315733745
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know why Hydra thinks that is responsible for the failure.

On master, the failure is introduced by
```
commit 1a25495b6344c832dc3750dc9b8a95fd2d68583c
Author: Tim Steinbach <tim@nequissimus.com>
Date:   Sun Jun 25 21:13:23 2017 -0400

    git: 2.13.1 -> 2.13.2
```
