From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] confd service: change default etcd port 4001 -> 2379
Date: Thu, 29 Sep 2016 17:54:48 +0000
Message-ID: <19060.c250542238@nixpkgs.nixlore.dev>
In-Reply-To: <19060@nixpkgs.nixlore.dev>
References: <19060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19060#issuecomment-250542238
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@joachifm I did a quick check and as far as I can tell 16.09 is using etcd 2.3.7 which is listening on both the old 4001 and the new 2379 ports, so it's not strictly necessary to port it back, but it shouldn't hurt either.
