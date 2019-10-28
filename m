From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] symlinkJoin: fix cross
Date: Mon, 28 Oct 2019 17:42:35 +0000
Message-ID: <72173.r308031271@nixpkgs.nixlore.dev>
In-Reply-To: <72173@nixpkgs.nixlore.dev>
References: <72173@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72173#pullrequestreview-308031271
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Good catch! I have no idea either. `xorg`, as the premier example of `newScope` has had an....evolving cross story (it's still not good enough), but not in a way that I'd think would have made this work before.

Reviewed-by: Ericson2314 <Ericson2314@users.noreply.github.com>
