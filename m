From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] TheanoWithCuda: cudnn shouldn't be optional
Date: Thu, 01 Jun 2017 22:04:10 +0000
Message-ID: <26263.c305633721@nixpkgs.nixlore.dev>
In-Reply-To: <26263@nixpkgs.nixlore.dev>
References: <26263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26263#issuecomment-305633721
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I've updated it to just include cudnn unconditionally now.  I was pretty trivial, so I haven't personally tested it yet.  Presumably the Travis CI system will do that.
