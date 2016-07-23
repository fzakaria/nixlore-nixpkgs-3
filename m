From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Group `netdev` is missing when using Avahi
Date: Sat, 23 Jul 2016 09:40:33 +0000
Message-ID: <5404.c234709584@nixpkgs.nixlore.dev>
In-Reply-To: <5404@nixpkgs.nixlore.dev>
References: <5404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5404#issuecomment-234709584
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It hasn't bothered me enough to do anything about it. My user is (overly) privileged, so I didn't have a use for the "netdev" group. But I can imagine there are use cases where it's useful. (Less privileged users that are allowed to do certain things with networking / avahi.

Also, I'm worried about exhausting the user/group namespace in NixOS :-)
