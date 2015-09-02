From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bash build failure on 15.09
Date: Wed, 02 Sep 2015 12:21:04 +0000
Message-ID: <9504.c137053206@nixpkgs.nixlore.dev>
In-Reply-To: <9504@nixpkgs.nixlore.dev>
References: <9504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9504#issuecomment-137053206
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if `doc` output is GCed and later referenced, it's not pure anymore in this case.
