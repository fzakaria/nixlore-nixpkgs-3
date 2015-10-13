From: "nckx" <nckx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't enable copy-com service
Date: Tue, 13 Oct 2015 19:02:56 +0000
Message-ID: <10379.c147815219@nixpkgs.nixlore.dev>
In-Reply-To: <10379@nixpkgs.nixlore.dev>
References: <10379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10379#issuecomment-147815219
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm quite certain that ordering non-legacy (sysvinit) services after `network.target` is never correct, so I'm going to push that to master now.

Please cherry-pick a65cf63f55b0e808f7b5bf9a52ed330b73a01f03 and try again.
