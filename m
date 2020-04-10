From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf: do a release build (without -g)
Date: Fri, 10 Apr 2020 13:33:08 +0000
Message-ID: <84867.c612030197@nixpkgs.nixlore.dev>
In-Reply-To: <84867@nixpkgs.nixlore.dev>
References: <84867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84867#issuecomment-612030197
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not in favour of removing `-g` on Linux, but instead would prefer to make this a Darwin-only workaround -- details in https://github.com/NixOS/nixpkgs/issues/73919#issuecomment-612029854.
