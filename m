From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] More helpful message when refusing to evaluate "broken" package
Date: Thu, 01 May 2014 09:22:11 +0000
Message-ID: <2455.c41894881@nixpkgs.nixlore.dev>
In-Reply-To: <2455@nixpkgs.nixlore.dev>
References: <2455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2455#issuecomment-41894881
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The size will still be O(n) :-)

Joking aside, isn't potentially important errors already hidden in between all the "not supported on platform" and "marked as broken" messages? Is there a way to separate "real" eval errors and warnings about broken/unsupported packages?
