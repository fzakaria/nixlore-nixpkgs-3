From: "matthiasbeyer" <matthiasbeyer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Remove python 2.6
Date: Sat, 11 Jul 2015 08:33:15 +0000
Message-ID: <8733.c120596330@nixpkgs.nixlore.dev>
In-Reply-To: <8733@nixpkgs.nixlore.dev>
References: <8733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8733#issuecomment-120596330
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat While I consider emptying the platforms variable seems like an ugly hack to me, I'm fine with marking it as broken.

Maybe we should introduce another variable `endOfLive` or something exactly for this case.
