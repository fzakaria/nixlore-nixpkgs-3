From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing IPv6 privacy extensions for undeclared interfaces
Date: Thu, 11 Apr 2019 17:46:59 +0000
Message-ID: <56306.c482223311@nixpkgs.nixlore.dev>
In-Reply-To: <56306@nixpkgs.nixlore.dev>
References: <56306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56306#issuecomment-482223311
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've done a "half-way" fix in the above commit, what might be missing is an option to make it configurable. However, I'd be in favour of just enabling them universally until someone complains that they really need MAC-based SLAAC addresses. Opinions?
