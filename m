From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] quassel: fix sources
Date: Tue, 22 Mar 2016 13:41:14 +0000
Message-ID: <14118.c199820354@nixpkgs.nixlore.dev>
In-Reply-To: <14118@nixpkgs.nixlore.dev>
References: <14118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14118#issuecomment-199820354
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct. In the previous PR I said it was necessary but it was building
against the wrong source. I'm running kde5.quasselClient from this PR
locally and it works fine.

On Tue, 22 Mar 2016 13:24 Thomas Tuegel, notifications@github.com wrote:

> That patch is no longer necessary for Qt 5.5, I assume?
> 
> —
> You are receiving this because you authored the thread.
> Reply to this email directly or view it on GitHub
> https://github.com/NixOS/nixpkgs/pull/14118#issuecomment-199812570
