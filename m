From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Create a networking.proxy option
Date: Sun, 23 Nov 2014 23:02:47 +0000
Message-ID: <5058.c64139248@nixpkgs.nixlore.dev>
In-Reply-To: <5058@nixpkgs.nixlore.dev>
References: <5058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5058#issuecomment-64139248
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about calling them `networking.proxy.default`, `networking.proxy.http`, `networking.proxy.https` etc.
Then set e.g. `http_proxy` to `networking.proxy.http` or `networking.proxy.default` or don't set it.
