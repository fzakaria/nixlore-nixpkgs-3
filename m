From: "Yarny0" <Yarny0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] HylaFAX: fix ModemGroup, also minor metadata updates
Date: Thu, 11 Apr 2019 06:56:29 +0000
Message-ID: <59081.c481990533@nixpkgs.nixlore.dev>
In-Reply-To: <59081@nixpkgs.nixlore.dev>
References: <59081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59081#issuecomment-481990533
X-GitHub-Login: Yarny0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the motivation behind switching from sha256 -> sha512?

That's just a feeling in my gut that sha512 is certainly no less reliable, possibly more one day. There is not need for this change beyond.

We can also drop this commit .. should we? Should I replace the pull request?
