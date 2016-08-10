From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] concatMap: reimplement using foldl'
Date: Wed, 10 Aug 2016 09:39:32 +0000
Message-ID: <17626.c238816407@nixpkgs.nixlore.dev>
In-Reply-To: <17626@nixpkgs.nixlore.dev>
References: <17626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17626#issuecomment-238816407
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@edolstra I was just digging into that, thanks. But shouldn't map+flatten mean two loops either way?

I'm clearly missing something as my implementation is indeed slower and takes triple the ram.
