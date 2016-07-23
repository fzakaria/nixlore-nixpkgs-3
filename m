From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers is named confusingly
Date: Sat, 23 Jul 2016 14:37:36 +0000
Message-ID: <9192.c234721495@nixpkgs.nixlore.dev>
In-Reply-To: <9192@nixpkgs.nixlore.dev>
References: <9192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9192#issuecomment-234721495
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> making mutableUsers an alias?

reminds me, we don’t have a good deprecation scheme yet. I’d be in favor of actually deleting deprecated stuff after a while (that is with the next official release) and keeping aliases to an absolute minimum.
